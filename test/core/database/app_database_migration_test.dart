import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:traintracker/core/database/app_database.dart';

/// Simulates a pre-Journey database at schemaVersion 1: only
/// [FavoriteStops] exists, matching what was shipped before the Journeys
/// migration (`app_database.dart`) was introduced.
class _V1AppDatabase extends AppDatabase {
  _V1AppDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration =>
      MigrationStrategy(onCreate: (m) => m.createTable(favoriteStops));
}

void main() {
  test(
    'upgrading from schema v1 to v2 preserves favorites and adds the journey tables',
    () async {
      final dir =
          await Directory.systemTemp.createTemp('traintracker_migration_test');
      final file = File(p.join(dir.path, 'test.sqlite'));
      addTearDown(() => dir.delete(recursive: true));

      final v1 = _V1AppDatabase(NativeDatabase(file));
      await v1.into(v1.favoriteStops).insert(FavoriteStopsCompanion.insert(
            stopId: 'stop-1',
            name: 'Zürich HB',
            lat: 47.3779,
            lon: 8.5403,
            createdAt: DateTime(2026, 1, 1),
          ));
      await v1.close();

      final db = AppDatabase(NativeDatabase(file));
      addTearDown(db.close);

      final favorites = await db.select(db.favoriteStops).get();
      expect(favorites, hasLength(1));
      expect(favorites.single.name, 'Zürich HB');

      expect(await db.select(db.journeys).get(), isEmpty);
      expect(await db.select(db.journeyLegs).get(), isEmpty);
    },
  );
}
