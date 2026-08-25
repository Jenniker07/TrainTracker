import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'tables/favorite_stops.dart';
import 'tables/journey_legs.dart';
import 'tables/journeys.dart';

export 'tables/journey_legs.dart' show JourneyLegRole, LegInterruptionClassification;
export 'tables/journeys.dart' show JourneyStatus;

part 'app_database.g.dart';

@DriftDatabase(tables: [FavoriteStops, Journeys, JourneyLegs])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(journeys);
            await m.createTable(journeyLegs);
          }
        },
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'traintracker',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}
