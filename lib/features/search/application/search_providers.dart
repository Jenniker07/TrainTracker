import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/transitous/stop_search_repository.dart';
import '../../../core/transitous/transitous_client.dart';

final transitousClientProvider = Provider<TransitousClient>((ref) {
  return TransitousClient();
});

final stopSearchRepositoryProvider = Provider<StopSearchRepository>((ref) {
  return StopSearchRepository(ref.watch(transitousClientProvider));
});

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final favoriteStopsProvider = StreamProvider<List<FavoriteStop>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(db.favoriteStops)
        ..orderBy([(t) => OrderingTerm.asc(t.name)]))
      .watch();
});
