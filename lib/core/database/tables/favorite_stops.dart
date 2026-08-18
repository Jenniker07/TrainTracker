import 'package:drift/drift.dart';

/// Stops marked as favorites (spec 4.1). Favorites are stops only,
/// never addresses/places.
class FavoriteStops extends Table {
  TextColumn get stopId => text()();
  TextColumn get name => text()();
  RealColumn get lat => real()();
  RealColumn get lon => real()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {stopId};
}
