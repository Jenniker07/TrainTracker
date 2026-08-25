// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FavoriteStopsTable extends FavoriteStops
    with TableInfo<$FavoriteStopsTable, FavoriteStop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteStopsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _stopIdMeta = const VerificationMeta('stopId');
  @override
  late final GeneratedColumn<String> stopId = GeneratedColumn<String>(
    'stop_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lonMeta = const VerificationMeta('lon');
  @override
  late final GeneratedColumn<double> lon = GeneratedColumn<double>(
    'lon',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [stopId, name, lat, lon, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_stops';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteStop> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('stop_id')) {
      context.handle(
        _stopIdMeta,
        stopId.isAcceptableOrUnknown(data['stop_id']!, _stopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_stopIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lon')) {
      context.handle(
        _lonMeta,
        lon.isAcceptableOrUnknown(data['lon']!, _lonMeta),
      );
    } else if (isInserting) {
      context.missing(_lonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {stopId};
  @override
  FavoriteStop map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteStop(
      stopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stop_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lon'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FavoriteStopsTable createAlias(String alias) {
    return $FavoriteStopsTable(attachedDatabase, alias);
  }
}

class FavoriteStop extends DataClass implements Insertable<FavoriteStop> {
  final String stopId;
  final String name;
  final double lat;
  final double lon;
  final DateTime createdAt;
  const FavoriteStop({
    required this.stopId,
    required this.name,
    required this.lat,
    required this.lon,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['stop_id'] = Variable<String>(stopId);
    map['name'] = Variable<String>(name);
    map['lat'] = Variable<double>(lat);
    map['lon'] = Variable<double>(lon);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FavoriteStopsCompanion toCompanion(bool nullToAbsent) {
    return FavoriteStopsCompanion(
      stopId: Value(stopId),
      name: Value(name),
      lat: Value(lat),
      lon: Value(lon),
      createdAt: Value(createdAt),
    );
  }

  factory FavoriteStop.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteStop(
      stopId: serializer.fromJson<String>(json['stopId']),
      name: serializer.fromJson<String>(json['name']),
      lat: serializer.fromJson<double>(json['lat']),
      lon: serializer.fromJson<double>(json['lon']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'stopId': serializer.toJson<String>(stopId),
      'name': serializer.toJson<String>(name),
      'lat': serializer.toJson<double>(lat),
      'lon': serializer.toJson<double>(lon),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FavoriteStop copyWith({
    String? stopId,
    String? name,
    double? lat,
    double? lon,
    DateTime? createdAt,
  }) => FavoriteStop(
    stopId: stopId ?? this.stopId,
    name: name ?? this.name,
    lat: lat ?? this.lat,
    lon: lon ?? this.lon,
    createdAt: createdAt ?? this.createdAt,
  );
  FavoriteStop copyWithCompanion(FavoriteStopsCompanion data) {
    return FavoriteStop(
      stopId: data.stopId.present ? data.stopId.value : this.stopId,
      name: data.name.present ? data.name.value : this.name,
      lat: data.lat.present ? data.lat.value : this.lat,
      lon: data.lon.present ? data.lon.value : this.lon,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteStop(')
          ..write('stopId: $stopId, ')
          ..write('name: $name, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(stopId, name, lat, lon, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteStop &&
          other.stopId == this.stopId &&
          other.name == this.name &&
          other.lat == this.lat &&
          other.lon == this.lon &&
          other.createdAt == this.createdAt);
}

class FavoriteStopsCompanion extends UpdateCompanion<FavoriteStop> {
  final Value<String> stopId;
  final Value<String> name;
  final Value<double> lat;
  final Value<double> lon;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FavoriteStopsCompanion({
    this.stopId = const Value.absent(),
    this.name = const Value.absent(),
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoriteStopsCompanion.insert({
    required String stopId,
    required String name,
    required double lat,
    required double lon,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : stopId = Value(stopId),
       name = Value(name),
       lat = Value(lat),
       lon = Value(lon),
       createdAt = Value(createdAt);
  static Insertable<FavoriteStop> custom({
    Expression<String>? stopId,
    Expression<String>? name,
    Expression<double>? lat,
    Expression<double>? lon,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (stopId != null) 'stop_id': stopId,
      if (name != null) 'name': name,
      if (lat != null) 'lat': lat,
      if (lon != null) 'lon': lon,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoriteStopsCompanion copyWith({
    Value<String>? stopId,
    Value<String>? name,
    Value<double>? lat,
    Value<double>? lon,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return FavoriteStopsCompanion(
      stopId: stopId ?? this.stopId,
      name: name ?? this.name,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (stopId.present) {
      map['stop_id'] = Variable<String>(stopId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lon.present) {
      map['lon'] = Variable<double>(lon.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteStopsCompanion(')
          ..write('stopId: $stopId, ')
          ..write('name: $name, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JourneysTable extends Journeys with TableInfo<$JourneysTable, Journey> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JourneysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<JourneyStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<JourneyStatus>($JourneysTable.$converterstatus);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _baselineDepartureMeta = const VerificationMeta(
    'baselineDeparture',
  );
  @override
  late final GeneratedColumn<DateTime> baselineDeparture =
      GeneratedColumn<DateTime>(
        'baseline_departure',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _baselineArrivalMeta = const VerificationMeta(
    'baselineArrival',
  );
  @override
  late final GeneratedColumn<DateTime> baselineArrival =
      GeneratedColumn<DateTime>(
        'baseline_arrival',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _actualArrivalMeta = const VerificationMeta(
    'actualArrival',
  );
  @override
  late final GeneratedColumn<DateTime> actualArrival =
      GeneratedColumn<DateTime>(
        'actual_arrival',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _hasRealtimeDataMeta = const VerificationMeta(
    'hasRealtimeData',
  );
  @override
  late final GeneratedColumn<bool> hasRealtimeData = GeneratedColumn<bool>(
    'has_realtime_data',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_realtime_data" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _matchedPolylineMeta = const VerificationMeta(
    'matchedPolyline',
  );
  @override
  late final GeneratedColumn<String> matchedPolyline = GeneratedColumn<String>(
    'matched_polyline',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _originStopIdMeta = const VerificationMeta(
    'originStopId',
  );
  @override
  late final GeneratedColumn<String> originStopId = GeneratedColumn<String>(
    'origin_stop_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originNameMeta = const VerificationMeta(
    'originName',
  );
  @override
  late final GeneratedColumn<String> originName = GeneratedColumn<String>(
    'origin_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _destinationStopIdMeta = const VerificationMeta(
    'destinationStopId',
  );
  @override
  late final GeneratedColumn<String> destinationStopId =
      GeneratedColumn<String>(
        'destination_stop_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _destinationNameMeta = const VerificationMeta(
    'destinationName',
  );
  @override
  late final GeneratedColumn<String> destinationName = GeneratedColumn<String>(
    'destination_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _journeyDateMeta = const VerificationMeta(
    'journeyDate',
  );
  @override
  late final GeneratedColumn<String> journeyDate = GeneratedColumn<String>(
    'journey_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceItineraryIdMeta = const VerificationMeta(
    'sourceItineraryId',
  );
  @override
  late final GeneratedColumn<String> sourceItineraryId =
      GeneratedColumn<String>(
        'source_itinerary_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _alarmFiredMeta = const VerificationMeta(
    'alarmFired',
  );
  @override
  late final GeneratedColumn<bool> alarmFired = GeneratedColumn<bool>(
    'alarm_fired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alarm_fired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    status,
    createdAt,
    startedAt,
    completedAt,
    baselineDeparture,
    baselineArrival,
    actualArrival,
    hasRealtimeData,
    matchedPolyline,
    originStopId,
    originName,
    destinationStopId,
    destinationName,
    journeyDate,
    sourceItineraryId,
    alarmFired,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journeys';
  @override
  VerificationContext validateIntegrity(
    Insertable<Journey> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('baseline_departure')) {
      context.handle(
        _baselineDepartureMeta,
        baselineDeparture.isAcceptableOrUnknown(
          data['baseline_departure']!,
          _baselineDepartureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baselineDepartureMeta);
    }
    if (data.containsKey('baseline_arrival')) {
      context.handle(
        _baselineArrivalMeta,
        baselineArrival.isAcceptableOrUnknown(
          data['baseline_arrival']!,
          _baselineArrivalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baselineArrivalMeta);
    }
    if (data.containsKey('actual_arrival')) {
      context.handle(
        _actualArrivalMeta,
        actualArrival.isAcceptableOrUnknown(
          data['actual_arrival']!,
          _actualArrivalMeta,
        ),
      );
    }
    if (data.containsKey('has_realtime_data')) {
      context.handle(
        _hasRealtimeDataMeta,
        hasRealtimeData.isAcceptableOrUnknown(
          data['has_realtime_data']!,
          _hasRealtimeDataMeta,
        ),
      );
    }
    if (data.containsKey('matched_polyline')) {
      context.handle(
        _matchedPolylineMeta,
        matchedPolyline.isAcceptableOrUnknown(
          data['matched_polyline']!,
          _matchedPolylineMeta,
        ),
      );
    }
    if (data.containsKey('origin_stop_id')) {
      context.handle(
        _originStopIdMeta,
        originStopId.isAcceptableOrUnknown(
          data['origin_stop_id']!,
          _originStopIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originStopIdMeta);
    }
    if (data.containsKey('origin_name')) {
      context.handle(
        _originNameMeta,
        originName.isAcceptableOrUnknown(data['origin_name']!, _originNameMeta),
      );
    } else if (isInserting) {
      context.missing(_originNameMeta);
    }
    if (data.containsKey('destination_stop_id')) {
      context.handle(
        _destinationStopIdMeta,
        destinationStopId.isAcceptableOrUnknown(
          data['destination_stop_id']!,
          _destinationStopIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destinationStopIdMeta);
    }
    if (data.containsKey('destination_name')) {
      context.handle(
        _destinationNameMeta,
        destinationName.isAcceptableOrUnknown(
          data['destination_name']!,
          _destinationNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destinationNameMeta);
    }
    if (data.containsKey('journey_date')) {
      context.handle(
        _journeyDateMeta,
        journeyDate.isAcceptableOrUnknown(
          data['journey_date']!,
          _journeyDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_journeyDateMeta);
    }
    if (data.containsKey('source_itinerary_id')) {
      context.handle(
        _sourceItineraryIdMeta,
        sourceItineraryId.isAcceptableOrUnknown(
          data['source_itinerary_id']!,
          _sourceItineraryIdMeta,
        ),
      );
    }
    if (data.containsKey('alarm_fired')) {
      context.handle(
        _alarmFiredMeta,
        alarmFired.isAcceptableOrUnknown(data['alarm_fired']!, _alarmFiredMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Journey map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Journey(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      status: $JourneysTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      baselineDeparture: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}baseline_departure'],
      )!,
      baselineArrival: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}baseline_arrival'],
      )!,
      actualArrival: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actual_arrival'],
      ),
      hasRealtimeData: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_realtime_data'],
      )!,
      matchedPolyline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}matched_polyline'],
      ),
      originStopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_stop_id'],
      )!,
      originName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin_name'],
      )!,
      destinationStopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_stop_id'],
      )!,
      destinationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}destination_name'],
      )!,
      journeyDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journey_date'],
      )!,
      sourceItineraryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_itinerary_id'],
      ),
      alarmFired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alarm_fired'],
      )!,
    );
  }

  @override
  $JourneysTable createAlias(String alias) {
    return $JourneysTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<JourneyStatus, String, String> $converterstatus =
      const EnumNameConverter<JourneyStatus>(JourneyStatus.values);
}

class Journey extends DataClass implements Insertable<Journey> {
  final String id;
  final JourneyStatus status;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final DateTime baselineDeparture;
  final DateTime baselineArrival;
  final DateTime? actualArrival;

  /// False for backfilled journeys (spec 4.7) — excluded from delay
  /// statistics.
  final bool hasRealtimeData;

  /// Encoded polyline (see `polyline_codec.dart`), computed once at
  /// completion (spec 4.5), never recomputed on map view.
  final String? matchedPolyline;
  final String originStopId;
  final String originName;
  final String destinationStopId;
  final String destinationName;

  /// Local calendar date (yyyy-MM-dd) this journey ran on — lets Karte
  /// and Statistik filter by day/period without redoing timezone math per
  /// query.
  final String journeyDate;

  /// The Transitous itinerary id this journey was started/backfilled
  /// from. A debugging aid only, never authoritative — baseline and
  /// actual legs are frozen independently in [JourneyLegs].
  final String? sourceItineraryId;

  /// Guards the Ausstiegs-Alarm (spec 4.4/4.8) from firing more than once.
  final bool alarmFired;
  const Journey({
    required this.id,
    required this.status,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
    required this.baselineDeparture,
    required this.baselineArrival,
    this.actualArrival,
    required this.hasRealtimeData,
    this.matchedPolyline,
    required this.originStopId,
    required this.originName,
    required this.destinationStopId,
    required this.destinationName,
    required this.journeyDate,
    this.sourceItineraryId,
    required this.alarmFired,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['status'] = Variable<String>(
        $JourneysTable.$converterstatus.toSql(status),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['baseline_departure'] = Variable<DateTime>(baselineDeparture);
    map['baseline_arrival'] = Variable<DateTime>(baselineArrival);
    if (!nullToAbsent || actualArrival != null) {
      map['actual_arrival'] = Variable<DateTime>(actualArrival);
    }
    map['has_realtime_data'] = Variable<bool>(hasRealtimeData);
    if (!nullToAbsent || matchedPolyline != null) {
      map['matched_polyline'] = Variable<String>(matchedPolyline);
    }
    map['origin_stop_id'] = Variable<String>(originStopId);
    map['origin_name'] = Variable<String>(originName);
    map['destination_stop_id'] = Variable<String>(destinationStopId);
    map['destination_name'] = Variable<String>(destinationName);
    map['journey_date'] = Variable<String>(journeyDate);
    if (!nullToAbsent || sourceItineraryId != null) {
      map['source_itinerary_id'] = Variable<String>(sourceItineraryId);
    }
    map['alarm_fired'] = Variable<bool>(alarmFired);
    return map;
  }

  JourneysCompanion toCompanion(bool nullToAbsent) {
    return JourneysCompanion(
      id: Value(id),
      status: Value(status),
      createdAt: Value(createdAt),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      baselineDeparture: Value(baselineDeparture),
      baselineArrival: Value(baselineArrival),
      actualArrival: actualArrival == null && nullToAbsent
          ? const Value.absent()
          : Value(actualArrival),
      hasRealtimeData: Value(hasRealtimeData),
      matchedPolyline: matchedPolyline == null && nullToAbsent
          ? const Value.absent()
          : Value(matchedPolyline),
      originStopId: Value(originStopId),
      originName: Value(originName),
      destinationStopId: Value(destinationStopId),
      destinationName: Value(destinationName),
      journeyDate: Value(journeyDate),
      sourceItineraryId: sourceItineraryId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceItineraryId),
      alarmFired: Value(alarmFired),
    );
  }

  factory Journey.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Journey(
      id: serializer.fromJson<String>(json['id']),
      status: $JourneysTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      baselineDeparture: serializer.fromJson<DateTime>(
        json['baselineDeparture'],
      ),
      baselineArrival: serializer.fromJson<DateTime>(json['baselineArrival']),
      actualArrival: serializer.fromJson<DateTime?>(json['actualArrival']),
      hasRealtimeData: serializer.fromJson<bool>(json['hasRealtimeData']),
      matchedPolyline: serializer.fromJson<String?>(json['matchedPolyline']),
      originStopId: serializer.fromJson<String>(json['originStopId']),
      originName: serializer.fromJson<String>(json['originName']),
      destinationStopId: serializer.fromJson<String>(json['destinationStopId']),
      destinationName: serializer.fromJson<String>(json['destinationName']),
      journeyDate: serializer.fromJson<String>(json['journeyDate']),
      sourceItineraryId: serializer.fromJson<String?>(
        json['sourceItineraryId'],
      ),
      alarmFired: serializer.fromJson<bool>(json['alarmFired']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'status': serializer.toJson<String>(
        $JourneysTable.$converterstatus.toJson(status),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'baselineDeparture': serializer.toJson<DateTime>(baselineDeparture),
      'baselineArrival': serializer.toJson<DateTime>(baselineArrival),
      'actualArrival': serializer.toJson<DateTime?>(actualArrival),
      'hasRealtimeData': serializer.toJson<bool>(hasRealtimeData),
      'matchedPolyline': serializer.toJson<String?>(matchedPolyline),
      'originStopId': serializer.toJson<String>(originStopId),
      'originName': serializer.toJson<String>(originName),
      'destinationStopId': serializer.toJson<String>(destinationStopId),
      'destinationName': serializer.toJson<String>(destinationName),
      'journeyDate': serializer.toJson<String>(journeyDate),
      'sourceItineraryId': serializer.toJson<String?>(sourceItineraryId),
      'alarmFired': serializer.toJson<bool>(alarmFired),
    };
  }

  Journey copyWith({
    String? id,
    JourneyStatus? status,
    DateTime? createdAt,
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    DateTime? baselineDeparture,
    DateTime? baselineArrival,
    Value<DateTime?> actualArrival = const Value.absent(),
    bool? hasRealtimeData,
    Value<String?> matchedPolyline = const Value.absent(),
    String? originStopId,
    String? originName,
    String? destinationStopId,
    String? destinationName,
    String? journeyDate,
    Value<String?> sourceItineraryId = const Value.absent(),
    bool? alarmFired,
  }) => Journey(
    id: id ?? this.id,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    baselineDeparture: baselineDeparture ?? this.baselineDeparture,
    baselineArrival: baselineArrival ?? this.baselineArrival,
    actualArrival: actualArrival.present
        ? actualArrival.value
        : this.actualArrival,
    hasRealtimeData: hasRealtimeData ?? this.hasRealtimeData,
    matchedPolyline: matchedPolyline.present
        ? matchedPolyline.value
        : this.matchedPolyline,
    originStopId: originStopId ?? this.originStopId,
    originName: originName ?? this.originName,
    destinationStopId: destinationStopId ?? this.destinationStopId,
    destinationName: destinationName ?? this.destinationName,
    journeyDate: journeyDate ?? this.journeyDate,
    sourceItineraryId: sourceItineraryId.present
        ? sourceItineraryId.value
        : this.sourceItineraryId,
    alarmFired: alarmFired ?? this.alarmFired,
  );
  Journey copyWithCompanion(JourneysCompanion data) {
    return Journey(
      id: data.id.present ? data.id.value : this.id,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      baselineDeparture: data.baselineDeparture.present
          ? data.baselineDeparture.value
          : this.baselineDeparture,
      baselineArrival: data.baselineArrival.present
          ? data.baselineArrival.value
          : this.baselineArrival,
      actualArrival: data.actualArrival.present
          ? data.actualArrival.value
          : this.actualArrival,
      hasRealtimeData: data.hasRealtimeData.present
          ? data.hasRealtimeData.value
          : this.hasRealtimeData,
      matchedPolyline: data.matchedPolyline.present
          ? data.matchedPolyline.value
          : this.matchedPolyline,
      originStopId: data.originStopId.present
          ? data.originStopId.value
          : this.originStopId,
      originName: data.originName.present
          ? data.originName.value
          : this.originName,
      destinationStopId: data.destinationStopId.present
          ? data.destinationStopId.value
          : this.destinationStopId,
      destinationName: data.destinationName.present
          ? data.destinationName.value
          : this.destinationName,
      journeyDate: data.journeyDate.present
          ? data.journeyDate.value
          : this.journeyDate,
      sourceItineraryId: data.sourceItineraryId.present
          ? data.sourceItineraryId.value
          : this.sourceItineraryId,
      alarmFired: data.alarmFired.present
          ? data.alarmFired.value
          : this.alarmFired,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Journey(')
          ..write('id: $id, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('baselineDeparture: $baselineDeparture, ')
          ..write('baselineArrival: $baselineArrival, ')
          ..write('actualArrival: $actualArrival, ')
          ..write('hasRealtimeData: $hasRealtimeData, ')
          ..write('matchedPolyline: $matchedPolyline, ')
          ..write('originStopId: $originStopId, ')
          ..write('originName: $originName, ')
          ..write('destinationStopId: $destinationStopId, ')
          ..write('destinationName: $destinationName, ')
          ..write('journeyDate: $journeyDate, ')
          ..write('sourceItineraryId: $sourceItineraryId, ')
          ..write('alarmFired: $alarmFired')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    status,
    createdAt,
    startedAt,
    completedAt,
    baselineDeparture,
    baselineArrival,
    actualArrival,
    hasRealtimeData,
    matchedPolyline,
    originStopId,
    originName,
    destinationStopId,
    destinationName,
    journeyDate,
    sourceItineraryId,
    alarmFired,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Journey &&
          other.id == this.id &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.baselineDeparture == this.baselineDeparture &&
          other.baselineArrival == this.baselineArrival &&
          other.actualArrival == this.actualArrival &&
          other.hasRealtimeData == this.hasRealtimeData &&
          other.matchedPolyline == this.matchedPolyline &&
          other.originStopId == this.originStopId &&
          other.originName == this.originName &&
          other.destinationStopId == this.destinationStopId &&
          other.destinationName == this.destinationName &&
          other.journeyDate == this.journeyDate &&
          other.sourceItineraryId == this.sourceItineraryId &&
          other.alarmFired == this.alarmFired);
}

class JourneysCompanion extends UpdateCompanion<Journey> {
  final Value<String> id;
  final Value<JourneyStatus> status;
  final Value<DateTime> createdAt;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> completedAt;
  final Value<DateTime> baselineDeparture;
  final Value<DateTime> baselineArrival;
  final Value<DateTime?> actualArrival;
  final Value<bool> hasRealtimeData;
  final Value<String?> matchedPolyline;
  final Value<String> originStopId;
  final Value<String> originName;
  final Value<String> destinationStopId;
  final Value<String> destinationName;
  final Value<String> journeyDate;
  final Value<String?> sourceItineraryId;
  final Value<bool> alarmFired;
  final Value<int> rowid;
  const JourneysCompanion({
    this.id = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.baselineDeparture = const Value.absent(),
    this.baselineArrival = const Value.absent(),
    this.actualArrival = const Value.absent(),
    this.hasRealtimeData = const Value.absent(),
    this.matchedPolyline = const Value.absent(),
    this.originStopId = const Value.absent(),
    this.originName = const Value.absent(),
    this.destinationStopId = const Value.absent(),
    this.destinationName = const Value.absent(),
    this.journeyDate = const Value.absent(),
    this.sourceItineraryId = const Value.absent(),
    this.alarmFired = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JourneysCompanion.insert({
    required String id,
    required JourneyStatus status,
    required DateTime createdAt,
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required DateTime baselineDeparture,
    required DateTime baselineArrival,
    this.actualArrival = const Value.absent(),
    this.hasRealtimeData = const Value.absent(),
    this.matchedPolyline = const Value.absent(),
    required String originStopId,
    required String originName,
    required String destinationStopId,
    required String destinationName,
    required String journeyDate,
    this.sourceItineraryId = const Value.absent(),
    this.alarmFired = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       status = Value(status),
       createdAt = Value(createdAt),
       baselineDeparture = Value(baselineDeparture),
       baselineArrival = Value(baselineArrival),
       originStopId = Value(originStopId),
       originName = Value(originName),
       destinationStopId = Value(destinationStopId),
       destinationName = Value(destinationName),
       journeyDate = Value(journeyDate);
  static Insertable<Journey> custom({
    Expression<String>? id,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? baselineDeparture,
    Expression<DateTime>? baselineArrival,
    Expression<DateTime>? actualArrival,
    Expression<bool>? hasRealtimeData,
    Expression<String>? matchedPolyline,
    Expression<String>? originStopId,
    Expression<String>? originName,
    Expression<String>? destinationStopId,
    Expression<String>? destinationName,
    Expression<String>? journeyDate,
    Expression<String>? sourceItineraryId,
    Expression<bool>? alarmFired,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (baselineDeparture != null) 'baseline_departure': baselineDeparture,
      if (baselineArrival != null) 'baseline_arrival': baselineArrival,
      if (actualArrival != null) 'actual_arrival': actualArrival,
      if (hasRealtimeData != null) 'has_realtime_data': hasRealtimeData,
      if (matchedPolyline != null) 'matched_polyline': matchedPolyline,
      if (originStopId != null) 'origin_stop_id': originStopId,
      if (originName != null) 'origin_name': originName,
      if (destinationStopId != null) 'destination_stop_id': destinationStopId,
      if (destinationName != null) 'destination_name': destinationName,
      if (journeyDate != null) 'journey_date': journeyDate,
      if (sourceItineraryId != null) 'source_itinerary_id': sourceItineraryId,
      if (alarmFired != null) 'alarm_fired': alarmFired,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JourneysCompanion copyWith({
    Value<String>? id,
    Value<JourneyStatus>? status,
    Value<DateTime>? createdAt,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? completedAt,
    Value<DateTime>? baselineDeparture,
    Value<DateTime>? baselineArrival,
    Value<DateTime?>? actualArrival,
    Value<bool>? hasRealtimeData,
    Value<String?>? matchedPolyline,
    Value<String>? originStopId,
    Value<String>? originName,
    Value<String>? destinationStopId,
    Value<String>? destinationName,
    Value<String>? journeyDate,
    Value<String?>? sourceItineraryId,
    Value<bool>? alarmFired,
    Value<int>? rowid,
  }) {
    return JourneysCompanion(
      id: id ?? this.id,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      baselineDeparture: baselineDeparture ?? this.baselineDeparture,
      baselineArrival: baselineArrival ?? this.baselineArrival,
      actualArrival: actualArrival ?? this.actualArrival,
      hasRealtimeData: hasRealtimeData ?? this.hasRealtimeData,
      matchedPolyline: matchedPolyline ?? this.matchedPolyline,
      originStopId: originStopId ?? this.originStopId,
      originName: originName ?? this.originName,
      destinationStopId: destinationStopId ?? this.destinationStopId,
      destinationName: destinationName ?? this.destinationName,
      journeyDate: journeyDate ?? this.journeyDate,
      sourceItineraryId: sourceItineraryId ?? this.sourceItineraryId,
      alarmFired: alarmFired ?? this.alarmFired,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $JourneysTable.$converterstatus.toSql(status.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (baselineDeparture.present) {
      map['baseline_departure'] = Variable<DateTime>(baselineDeparture.value);
    }
    if (baselineArrival.present) {
      map['baseline_arrival'] = Variable<DateTime>(baselineArrival.value);
    }
    if (actualArrival.present) {
      map['actual_arrival'] = Variable<DateTime>(actualArrival.value);
    }
    if (hasRealtimeData.present) {
      map['has_realtime_data'] = Variable<bool>(hasRealtimeData.value);
    }
    if (matchedPolyline.present) {
      map['matched_polyline'] = Variable<String>(matchedPolyline.value);
    }
    if (originStopId.present) {
      map['origin_stop_id'] = Variable<String>(originStopId.value);
    }
    if (originName.present) {
      map['origin_name'] = Variable<String>(originName.value);
    }
    if (destinationStopId.present) {
      map['destination_stop_id'] = Variable<String>(destinationStopId.value);
    }
    if (destinationName.present) {
      map['destination_name'] = Variable<String>(destinationName.value);
    }
    if (journeyDate.present) {
      map['journey_date'] = Variable<String>(journeyDate.value);
    }
    if (sourceItineraryId.present) {
      map['source_itinerary_id'] = Variable<String>(sourceItineraryId.value);
    }
    if (alarmFired.present) {
      map['alarm_fired'] = Variable<bool>(alarmFired.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JourneysCompanion(')
          ..write('id: $id, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('baselineDeparture: $baselineDeparture, ')
          ..write('baselineArrival: $baselineArrival, ')
          ..write('actualArrival: $actualArrival, ')
          ..write('hasRealtimeData: $hasRealtimeData, ')
          ..write('matchedPolyline: $matchedPolyline, ')
          ..write('originStopId: $originStopId, ')
          ..write('originName: $originName, ')
          ..write('destinationStopId: $destinationStopId, ')
          ..write('destinationName: $destinationName, ')
          ..write('journeyDate: $journeyDate, ')
          ..write('sourceItineraryId: $sourceItineraryId, ')
          ..write('alarmFired: $alarmFired, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JourneyLegsTable extends JourneyLegs
    with TableInfo<$JourneyLegsTable, JourneyLeg> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JourneyLegsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _journeyIdMeta = const VerificationMeta(
    'journeyId',
  );
  @override
  late final GeneratedColumn<String> journeyId = GeneratedColumn<String>(
    'journey_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES journeys (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<JourneyLegRole, String> role =
      GeneratedColumn<String>(
        'role',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<JourneyLegRole>($JourneyLegsTable.$converterrole);
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromStopIdMeta = const VerificationMeta(
    'fromStopId',
  );
  @override
  late final GeneratedColumn<String> fromStopId = GeneratedColumn<String>(
    'from_stop_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fromNameMeta = const VerificationMeta(
    'fromName',
  );
  @override
  late final GeneratedColumn<String> fromName = GeneratedColumn<String>(
    'from_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromLatMeta = const VerificationMeta(
    'fromLat',
  );
  @override
  late final GeneratedColumn<double> fromLat = GeneratedColumn<double>(
    'from_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromLonMeta = const VerificationMeta(
    'fromLon',
  );
  @override
  late final GeneratedColumn<double> fromLon = GeneratedColumn<double>(
    'from_lon',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromScheduledTrackMeta =
      const VerificationMeta('fromScheduledTrack');
  @override
  late final GeneratedColumn<String> fromScheduledTrack =
      GeneratedColumn<String>(
        'from_scheduled_track',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fromActualTrackMeta = const VerificationMeta(
    'fromActualTrack',
  );
  @override
  late final GeneratedColumn<String> fromActualTrack = GeneratedColumn<String>(
    'from_actual_track',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _toStopIdMeta = const VerificationMeta(
    'toStopId',
  );
  @override
  late final GeneratedColumn<String> toStopId = GeneratedColumn<String>(
    'to_stop_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _toNameMeta = const VerificationMeta('toName');
  @override
  late final GeneratedColumn<String> toName = GeneratedColumn<String>(
    'to_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toLatMeta = const VerificationMeta('toLat');
  @override
  late final GeneratedColumn<double> toLat = GeneratedColumn<double>(
    'to_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toLonMeta = const VerificationMeta('toLon');
  @override
  late final GeneratedColumn<double> toLon = GeneratedColumn<double>(
    'to_lon',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toScheduledTrackMeta = const VerificationMeta(
    'toScheduledTrack',
  );
  @override
  late final GeneratedColumn<String> toScheduledTrack = GeneratedColumn<String>(
    'to_scheduled_track',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _toActualTrackMeta = const VerificationMeta(
    'toActualTrack',
  );
  @override
  late final GeneratedColumn<String> toActualTrack = GeneratedColumn<String>(
    'to_actual_track',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduledDepartureMeta =
      const VerificationMeta('scheduledDeparture');
  @override
  late final GeneratedColumn<DateTime> scheduledDeparture =
      GeneratedColumn<DateTime>(
        'scheduled_departure',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _actualDepartureMeta = const VerificationMeta(
    'actualDeparture',
  );
  @override
  late final GeneratedColumn<DateTime> actualDeparture =
      GeneratedColumn<DateTime>(
        'actual_departure',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _scheduledArrivalMeta = const VerificationMeta(
    'scheduledArrival',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledArrival =
      GeneratedColumn<DateTime>(
        'scheduled_arrival',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _actualArrivalMeta = const VerificationMeta(
    'actualArrival',
  );
  @override
  late final GeneratedColumn<DateTime> actualArrival =
      GeneratedColumn<DateTime>(
        'actual_arrival',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _routeShortNameMeta = const VerificationMeta(
    'routeShortName',
  );
  @override
  late final GeneratedColumn<String> routeShortName = GeneratedColumn<String>(
    'route_short_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tripShortNameMeta = const VerificationMeta(
    'tripShortName',
  );
  @override
  late final GeneratedColumn<String> tripShortName = GeneratedColumn<String>(
    'trip_short_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headsignMeta = const VerificationMeta(
    'headsign',
  );
  @override
  late final GeneratedColumn<String> headsign = GeneratedColumn<String>(
    'headsign',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cancelledMeta = const VerificationMeta(
    'cancelled',
  );
  @override
  late final GeneratedColumn<bool> cancelled = GeneratedColumn<bool>(
    'cancelled',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("cancelled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _trafficCategoryMeta = const VerificationMeta(
    'trafficCategory',
  );
  @override
  late final GeneratedColumn<String> trafficCategory = GeneratedColumn<String>(
    'traffic_category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<double> distanceMeters = GeneratedColumn<double>(
    'distance_meters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _legPolylineMeta = const VerificationMeta(
    'legPolyline',
  );
  @override
  late final GeneratedColumn<String> legPolyline = GeneratedColumn<String>(
    'leg_polyline',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<
    LegInterruptionClassification?,
    String
  >
  interruptionClassification =
      GeneratedColumn<String>(
        'interruption_classification',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LegInterruptionClassification?>(
        $JourneyLegsTable.$converterinterruptionClassificationn,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    journeyId,
    role,
    sequence,
    mode,
    fromStopId,
    fromName,
    fromLat,
    fromLon,
    fromScheduledTrack,
    fromActualTrack,
    toStopId,
    toName,
    toLat,
    toLon,
    toScheduledTrack,
    toActualTrack,
    scheduledDeparture,
    actualDeparture,
    scheduledArrival,
    actualArrival,
    routeShortName,
    tripShortName,
    displayName,
    headsign,
    cancelled,
    trafficCategory,
    distanceMeters,
    legPolyline,
    interruptionClassification,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journey_legs';
  @override
  VerificationContext validateIntegrity(
    Insertable<JourneyLeg> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('journey_id')) {
      context.handle(
        _journeyIdMeta,
        journeyId.isAcceptableOrUnknown(data['journey_id']!, _journeyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_journeyIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('from_stop_id')) {
      context.handle(
        _fromStopIdMeta,
        fromStopId.isAcceptableOrUnknown(
          data['from_stop_id']!,
          _fromStopIdMeta,
        ),
      );
    }
    if (data.containsKey('from_name')) {
      context.handle(
        _fromNameMeta,
        fromName.isAcceptableOrUnknown(data['from_name']!, _fromNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fromNameMeta);
    }
    if (data.containsKey('from_lat')) {
      context.handle(
        _fromLatMeta,
        fromLat.isAcceptableOrUnknown(data['from_lat']!, _fromLatMeta),
      );
    } else if (isInserting) {
      context.missing(_fromLatMeta);
    }
    if (data.containsKey('from_lon')) {
      context.handle(
        _fromLonMeta,
        fromLon.isAcceptableOrUnknown(data['from_lon']!, _fromLonMeta),
      );
    } else if (isInserting) {
      context.missing(_fromLonMeta);
    }
    if (data.containsKey('from_scheduled_track')) {
      context.handle(
        _fromScheduledTrackMeta,
        fromScheduledTrack.isAcceptableOrUnknown(
          data['from_scheduled_track']!,
          _fromScheduledTrackMeta,
        ),
      );
    }
    if (data.containsKey('from_actual_track')) {
      context.handle(
        _fromActualTrackMeta,
        fromActualTrack.isAcceptableOrUnknown(
          data['from_actual_track']!,
          _fromActualTrackMeta,
        ),
      );
    }
    if (data.containsKey('to_stop_id')) {
      context.handle(
        _toStopIdMeta,
        toStopId.isAcceptableOrUnknown(data['to_stop_id']!, _toStopIdMeta),
      );
    }
    if (data.containsKey('to_name')) {
      context.handle(
        _toNameMeta,
        toName.isAcceptableOrUnknown(data['to_name']!, _toNameMeta),
      );
    } else if (isInserting) {
      context.missing(_toNameMeta);
    }
    if (data.containsKey('to_lat')) {
      context.handle(
        _toLatMeta,
        toLat.isAcceptableOrUnknown(data['to_lat']!, _toLatMeta),
      );
    } else if (isInserting) {
      context.missing(_toLatMeta);
    }
    if (data.containsKey('to_lon')) {
      context.handle(
        _toLonMeta,
        toLon.isAcceptableOrUnknown(data['to_lon']!, _toLonMeta),
      );
    } else if (isInserting) {
      context.missing(_toLonMeta);
    }
    if (data.containsKey('to_scheduled_track')) {
      context.handle(
        _toScheduledTrackMeta,
        toScheduledTrack.isAcceptableOrUnknown(
          data['to_scheduled_track']!,
          _toScheduledTrackMeta,
        ),
      );
    }
    if (data.containsKey('to_actual_track')) {
      context.handle(
        _toActualTrackMeta,
        toActualTrack.isAcceptableOrUnknown(
          data['to_actual_track']!,
          _toActualTrackMeta,
        ),
      );
    }
    if (data.containsKey('scheduled_departure')) {
      context.handle(
        _scheduledDepartureMeta,
        scheduledDeparture.isAcceptableOrUnknown(
          data['scheduled_departure']!,
          _scheduledDepartureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledDepartureMeta);
    }
    if (data.containsKey('actual_departure')) {
      context.handle(
        _actualDepartureMeta,
        actualDeparture.isAcceptableOrUnknown(
          data['actual_departure']!,
          _actualDepartureMeta,
        ),
      );
    }
    if (data.containsKey('scheduled_arrival')) {
      context.handle(
        _scheduledArrivalMeta,
        scheduledArrival.isAcceptableOrUnknown(
          data['scheduled_arrival']!,
          _scheduledArrivalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledArrivalMeta);
    }
    if (data.containsKey('actual_arrival')) {
      context.handle(
        _actualArrivalMeta,
        actualArrival.isAcceptableOrUnknown(
          data['actual_arrival']!,
          _actualArrivalMeta,
        ),
      );
    }
    if (data.containsKey('route_short_name')) {
      context.handle(
        _routeShortNameMeta,
        routeShortName.isAcceptableOrUnknown(
          data['route_short_name']!,
          _routeShortNameMeta,
        ),
      );
    }
    if (data.containsKey('trip_short_name')) {
      context.handle(
        _tripShortNameMeta,
        tripShortName.isAcceptableOrUnknown(
          data['trip_short_name']!,
          _tripShortNameMeta,
        ),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('headsign')) {
      context.handle(
        _headsignMeta,
        headsign.isAcceptableOrUnknown(data['headsign']!, _headsignMeta),
      );
    }
    if (data.containsKey('cancelled')) {
      context.handle(
        _cancelledMeta,
        cancelled.isAcceptableOrUnknown(data['cancelled']!, _cancelledMeta),
      );
    }
    if (data.containsKey('traffic_category')) {
      context.handle(
        _trafficCategoryMeta,
        trafficCategory.isAcceptableOrUnknown(
          data['traffic_category']!,
          _trafficCategoryMeta,
        ),
      );
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    }
    if (data.containsKey('leg_polyline')) {
      context.handle(
        _legPolylineMeta,
        legPolyline.isAcceptableOrUnknown(
          data['leg_polyline']!,
          _legPolylineMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JourneyLeg map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JourneyLeg(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      journeyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journey_id'],
      )!,
      role: $JourneyLegsTable.$converterrole.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}role'],
        )!,
      ),
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      fromStopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_stop_id'],
      ),
      fromName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_name'],
      )!,
      fromLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}from_lat'],
      )!,
      fromLon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}from_lon'],
      )!,
      fromScheduledTrack: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_scheduled_track'],
      ),
      fromActualTrack: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_actual_track'],
      ),
      toStopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_stop_id'],
      ),
      toName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_name'],
      )!,
      toLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}to_lat'],
      )!,
      toLon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}to_lon'],
      )!,
      toScheduledTrack: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_scheduled_track'],
      ),
      toActualTrack: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_actual_track'],
      ),
      scheduledDeparture: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_departure'],
      )!,
      actualDeparture: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actual_departure'],
      ),
      scheduledArrival: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_arrival'],
      )!,
      actualArrival: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actual_arrival'],
      ),
      routeShortName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route_short_name'],
      ),
      tripShortName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_short_name'],
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      headsign: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}headsign'],
      ),
      cancelled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cancelled'],
      ),
      trafficCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}traffic_category'],
      ),
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_meters'],
      ),
      legPolyline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}leg_polyline'],
      ),
      interruptionClassification: $JourneyLegsTable
          .$converterinterruptionClassificationn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}interruption_classification'],
            ),
          ),
    );
  }

  @override
  $JourneyLegsTable createAlias(String alias) {
    return $JourneyLegsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<JourneyLegRole, String, String> $converterrole =
      const EnumNameConverter<JourneyLegRole>(JourneyLegRole.values);
  static JsonTypeConverter2<LegInterruptionClassification, String, String>
  $converterinterruptionClassification =
      const EnumNameConverter<LegInterruptionClassification>(
        LegInterruptionClassification.values,
      );
  static JsonTypeConverter2<LegInterruptionClassification?, String?, String?>
  $converterinterruptionClassificationn = JsonTypeConverter2.asNullable(
    $converterinterruptionClassification,
  );
}

class JourneyLeg extends DataClass implements Insertable<JourneyLeg> {
  final int id;
  final String journeyId;
  final JourneyLegRole role;

  /// Position within the journey, 0-based, shared between the baseline
  /// and actual rows of the same leg.
  final int sequence;

  /// The MOTIS `Mode.apiName` wire value (`mode.dart`).
  final String mode;
  final String? fromStopId;
  final String fromName;
  final double fromLat;
  final double fromLon;
  final String? fromScheduledTrack;
  final String? fromActualTrack;
  final String? toStopId;
  final String toName;
  final double toLat;
  final double toLon;
  final String? toScheduledTrack;
  final String? toActualTrack;
  final DateTime scheduledDeparture;
  final DateTime? actualDeparture;
  final DateTime scheduledArrival;
  final DateTime? actualArrival;
  final String? routeShortName;
  final String? tripShortName;
  final String? displayName;
  final String? headsign;
  final bool? cancelled;

  /// The [TrafficCategory] name (`traffic_category.dart`) at capture
  /// time, frozen — later changes to the category/mode mapping never
  /// retroactively change historical statistics.
  final String? trafficCategory;

  /// Populated once by map-matching at journey completion (spec 4.5).
  final double? distanceMeters;
  final String? legPolyline;

  /// Set only on an actual leg immediately following a detected gap
  /// against the baseline plan (see `delay_calculation.dart`).
  final LegInterruptionClassification? interruptionClassification;
  const JourneyLeg({
    required this.id,
    required this.journeyId,
    required this.role,
    required this.sequence,
    required this.mode,
    this.fromStopId,
    required this.fromName,
    required this.fromLat,
    required this.fromLon,
    this.fromScheduledTrack,
    this.fromActualTrack,
    this.toStopId,
    required this.toName,
    required this.toLat,
    required this.toLon,
    this.toScheduledTrack,
    this.toActualTrack,
    required this.scheduledDeparture,
    this.actualDeparture,
    required this.scheduledArrival,
    this.actualArrival,
    this.routeShortName,
    this.tripShortName,
    this.displayName,
    this.headsign,
    this.cancelled,
    this.trafficCategory,
    this.distanceMeters,
    this.legPolyline,
    this.interruptionClassification,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['journey_id'] = Variable<String>(journeyId);
    {
      map['role'] = Variable<String>(
        $JourneyLegsTable.$converterrole.toSql(role),
      );
    }
    map['sequence'] = Variable<int>(sequence);
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || fromStopId != null) {
      map['from_stop_id'] = Variable<String>(fromStopId);
    }
    map['from_name'] = Variable<String>(fromName);
    map['from_lat'] = Variable<double>(fromLat);
    map['from_lon'] = Variable<double>(fromLon);
    if (!nullToAbsent || fromScheduledTrack != null) {
      map['from_scheduled_track'] = Variable<String>(fromScheduledTrack);
    }
    if (!nullToAbsent || fromActualTrack != null) {
      map['from_actual_track'] = Variable<String>(fromActualTrack);
    }
    if (!nullToAbsent || toStopId != null) {
      map['to_stop_id'] = Variable<String>(toStopId);
    }
    map['to_name'] = Variable<String>(toName);
    map['to_lat'] = Variable<double>(toLat);
    map['to_lon'] = Variable<double>(toLon);
    if (!nullToAbsent || toScheduledTrack != null) {
      map['to_scheduled_track'] = Variable<String>(toScheduledTrack);
    }
    if (!nullToAbsent || toActualTrack != null) {
      map['to_actual_track'] = Variable<String>(toActualTrack);
    }
    map['scheduled_departure'] = Variable<DateTime>(scheduledDeparture);
    if (!nullToAbsent || actualDeparture != null) {
      map['actual_departure'] = Variable<DateTime>(actualDeparture);
    }
    map['scheduled_arrival'] = Variable<DateTime>(scheduledArrival);
    if (!nullToAbsent || actualArrival != null) {
      map['actual_arrival'] = Variable<DateTime>(actualArrival);
    }
    if (!nullToAbsent || routeShortName != null) {
      map['route_short_name'] = Variable<String>(routeShortName);
    }
    if (!nullToAbsent || tripShortName != null) {
      map['trip_short_name'] = Variable<String>(tripShortName);
    }
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    if (!nullToAbsent || headsign != null) {
      map['headsign'] = Variable<String>(headsign);
    }
    if (!nullToAbsent || cancelled != null) {
      map['cancelled'] = Variable<bool>(cancelled);
    }
    if (!nullToAbsent || trafficCategory != null) {
      map['traffic_category'] = Variable<String>(trafficCategory);
    }
    if (!nullToAbsent || distanceMeters != null) {
      map['distance_meters'] = Variable<double>(distanceMeters);
    }
    if (!nullToAbsent || legPolyline != null) {
      map['leg_polyline'] = Variable<String>(legPolyline);
    }
    if (!nullToAbsent || interruptionClassification != null) {
      map['interruption_classification'] = Variable<String>(
        $JourneyLegsTable.$converterinterruptionClassificationn.toSql(
          interruptionClassification,
        ),
      );
    }
    return map;
  }

  JourneyLegsCompanion toCompanion(bool nullToAbsent) {
    return JourneyLegsCompanion(
      id: Value(id),
      journeyId: Value(journeyId),
      role: Value(role),
      sequence: Value(sequence),
      mode: Value(mode),
      fromStopId: fromStopId == null && nullToAbsent
          ? const Value.absent()
          : Value(fromStopId),
      fromName: Value(fromName),
      fromLat: Value(fromLat),
      fromLon: Value(fromLon),
      fromScheduledTrack: fromScheduledTrack == null && nullToAbsent
          ? const Value.absent()
          : Value(fromScheduledTrack),
      fromActualTrack: fromActualTrack == null && nullToAbsent
          ? const Value.absent()
          : Value(fromActualTrack),
      toStopId: toStopId == null && nullToAbsent
          ? const Value.absent()
          : Value(toStopId),
      toName: Value(toName),
      toLat: Value(toLat),
      toLon: Value(toLon),
      toScheduledTrack: toScheduledTrack == null && nullToAbsent
          ? const Value.absent()
          : Value(toScheduledTrack),
      toActualTrack: toActualTrack == null && nullToAbsent
          ? const Value.absent()
          : Value(toActualTrack),
      scheduledDeparture: Value(scheduledDeparture),
      actualDeparture: actualDeparture == null && nullToAbsent
          ? const Value.absent()
          : Value(actualDeparture),
      scheduledArrival: Value(scheduledArrival),
      actualArrival: actualArrival == null && nullToAbsent
          ? const Value.absent()
          : Value(actualArrival),
      routeShortName: routeShortName == null && nullToAbsent
          ? const Value.absent()
          : Value(routeShortName),
      tripShortName: tripShortName == null && nullToAbsent
          ? const Value.absent()
          : Value(tripShortName),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      headsign: headsign == null && nullToAbsent
          ? const Value.absent()
          : Value(headsign),
      cancelled: cancelled == null && nullToAbsent
          ? const Value.absent()
          : Value(cancelled),
      trafficCategory: trafficCategory == null && nullToAbsent
          ? const Value.absent()
          : Value(trafficCategory),
      distanceMeters: distanceMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceMeters),
      legPolyline: legPolyline == null && nullToAbsent
          ? const Value.absent()
          : Value(legPolyline),
      interruptionClassification:
          interruptionClassification == null && nullToAbsent
          ? const Value.absent()
          : Value(interruptionClassification),
    );
  }

  factory JourneyLeg.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JourneyLeg(
      id: serializer.fromJson<int>(json['id']),
      journeyId: serializer.fromJson<String>(json['journeyId']),
      role: $JourneyLegsTable.$converterrole.fromJson(
        serializer.fromJson<String>(json['role']),
      ),
      sequence: serializer.fromJson<int>(json['sequence']),
      mode: serializer.fromJson<String>(json['mode']),
      fromStopId: serializer.fromJson<String?>(json['fromStopId']),
      fromName: serializer.fromJson<String>(json['fromName']),
      fromLat: serializer.fromJson<double>(json['fromLat']),
      fromLon: serializer.fromJson<double>(json['fromLon']),
      fromScheduledTrack: serializer.fromJson<String?>(
        json['fromScheduledTrack'],
      ),
      fromActualTrack: serializer.fromJson<String?>(json['fromActualTrack']),
      toStopId: serializer.fromJson<String?>(json['toStopId']),
      toName: serializer.fromJson<String>(json['toName']),
      toLat: serializer.fromJson<double>(json['toLat']),
      toLon: serializer.fromJson<double>(json['toLon']),
      toScheduledTrack: serializer.fromJson<String?>(json['toScheduledTrack']),
      toActualTrack: serializer.fromJson<String?>(json['toActualTrack']),
      scheduledDeparture: serializer.fromJson<DateTime>(
        json['scheduledDeparture'],
      ),
      actualDeparture: serializer.fromJson<DateTime?>(json['actualDeparture']),
      scheduledArrival: serializer.fromJson<DateTime>(json['scheduledArrival']),
      actualArrival: serializer.fromJson<DateTime?>(json['actualArrival']),
      routeShortName: serializer.fromJson<String?>(json['routeShortName']),
      tripShortName: serializer.fromJson<String?>(json['tripShortName']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      headsign: serializer.fromJson<String?>(json['headsign']),
      cancelled: serializer.fromJson<bool?>(json['cancelled']),
      trafficCategory: serializer.fromJson<String?>(json['trafficCategory']),
      distanceMeters: serializer.fromJson<double?>(json['distanceMeters']),
      legPolyline: serializer.fromJson<String?>(json['legPolyline']),
      interruptionClassification: $JourneyLegsTable
          .$converterinterruptionClassificationn
          .fromJson(
            serializer.fromJson<String?>(json['interruptionClassification']),
          ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'journeyId': serializer.toJson<String>(journeyId),
      'role': serializer.toJson<String>(
        $JourneyLegsTable.$converterrole.toJson(role),
      ),
      'sequence': serializer.toJson<int>(sequence),
      'mode': serializer.toJson<String>(mode),
      'fromStopId': serializer.toJson<String?>(fromStopId),
      'fromName': serializer.toJson<String>(fromName),
      'fromLat': serializer.toJson<double>(fromLat),
      'fromLon': serializer.toJson<double>(fromLon),
      'fromScheduledTrack': serializer.toJson<String?>(fromScheduledTrack),
      'fromActualTrack': serializer.toJson<String?>(fromActualTrack),
      'toStopId': serializer.toJson<String?>(toStopId),
      'toName': serializer.toJson<String>(toName),
      'toLat': serializer.toJson<double>(toLat),
      'toLon': serializer.toJson<double>(toLon),
      'toScheduledTrack': serializer.toJson<String?>(toScheduledTrack),
      'toActualTrack': serializer.toJson<String?>(toActualTrack),
      'scheduledDeparture': serializer.toJson<DateTime>(scheduledDeparture),
      'actualDeparture': serializer.toJson<DateTime?>(actualDeparture),
      'scheduledArrival': serializer.toJson<DateTime>(scheduledArrival),
      'actualArrival': serializer.toJson<DateTime?>(actualArrival),
      'routeShortName': serializer.toJson<String?>(routeShortName),
      'tripShortName': serializer.toJson<String?>(tripShortName),
      'displayName': serializer.toJson<String?>(displayName),
      'headsign': serializer.toJson<String?>(headsign),
      'cancelled': serializer.toJson<bool?>(cancelled),
      'trafficCategory': serializer.toJson<String?>(trafficCategory),
      'distanceMeters': serializer.toJson<double?>(distanceMeters),
      'legPolyline': serializer.toJson<String?>(legPolyline),
      'interruptionClassification': serializer.toJson<String?>(
        $JourneyLegsTable.$converterinterruptionClassificationn.toJson(
          interruptionClassification,
        ),
      ),
    };
  }

  JourneyLeg copyWith({
    int? id,
    String? journeyId,
    JourneyLegRole? role,
    int? sequence,
    String? mode,
    Value<String?> fromStopId = const Value.absent(),
    String? fromName,
    double? fromLat,
    double? fromLon,
    Value<String?> fromScheduledTrack = const Value.absent(),
    Value<String?> fromActualTrack = const Value.absent(),
    Value<String?> toStopId = const Value.absent(),
    String? toName,
    double? toLat,
    double? toLon,
    Value<String?> toScheduledTrack = const Value.absent(),
    Value<String?> toActualTrack = const Value.absent(),
    DateTime? scheduledDeparture,
    Value<DateTime?> actualDeparture = const Value.absent(),
    DateTime? scheduledArrival,
    Value<DateTime?> actualArrival = const Value.absent(),
    Value<String?> routeShortName = const Value.absent(),
    Value<String?> tripShortName = const Value.absent(),
    Value<String?> displayName = const Value.absent(),
    Value<String?> headsign = const Value.absent(),
    Value<bool?> cancelled = const Value.absent(),
    Value<String?> trafficCategory = const Value.absent(),
    Value<double?> distanceMeters = const Value.absent(),
    Value<String?> legPolyline = const Value.absent(),
    Value<LegInterruptionClassification?> interruptionClassification =
        const Value.absent(),
  }) => JourneyLeg(
    id: id ?? this.id,
    journeyId: journeyId ?? this.journeyId,
    role: role ?? this.role,
    sequence: sequence ?? this.sequence,
    mode: mode ?? this.mode,
    fromStopId: fromStopId.present ? fromStopId.value : this.fromStopId,
    fromName: fromName ?? this.fromName,
    fromLat: fromLat ?? this.fromLat,
    fromLon: fromLon ?? this.fromLon,
    fromScheduledTrack: fromScheduledTrack.present
        ? fromScheduledTrack.value
        : this.fromScheduledTrack,
    fromActualTrack: fromActualTrack.present
        ? fromActualTrack.value
        : this.fromActualTrack,
    toStopId: toStopId.present ? toStopId.value : this.toStopId,
    toName: toName ?? this.toName,
    toLat: toLat ?? this.toLat,
    toLon: toLon ?? this.toLon,
    toScheduledTrack: toScheduledTrack.present
        ? toScheduledTrack.value
        : this.toScheduledTrack,
    toActualTrack: toActualTrack.present
        ? toActualTrack.value
        : this.toActualTrack,
    scheduledDeparture: scheduledDeparture ?? this.scheduledDeparture,
    actualDeparture: actualDeparture.present
        ? actualDeparture.value
        : this.actualDeparture,
    scheduledArrival: scheduledArrival ?? this.scheduledArrival,
    actualArrival: actualArrival.present
        ? actualArrival.value
        : this.actualArrival,
    routeShortName: routeShortName.present
        ? routeShortName.value
        : this.routeShortName,
    tripShortName: tripShortName.present
        ? tripShortName.value
        : this.tripShortName,
    displayName: displayName.present ? displayName.value : this.displayName,
    headsign: headsign.present ? headsign.value : this.headsign,
    cancelled: cancelled.present ? cancelled.value : this.cancelled,
    trafficCategory: trafficCategory.present
        ? trafficCategory.value
        : this.trafficCategory,
    distanceMeters: distanceMeters.present
        ? distanceMeters.value
        : this.distanceMeters,
    legPolyline: legPolyline.present ? legPolyline.value : this.legPolyline,
    interruptionClassification: interruptionClassification.present
        ? interruptionClassification.value
        : this.interruptionClassification,
  );
  JourneyLeg copyWithCompanion(JourneyLegsCompanion data) {
    return JourneyLeg(
      id: data.id.present ? data.id.value : this.id,
      journeyId: data.journeyId.present ? data.journeyId.value : this.journeyId,
      role: data.role.present ? data.role.value : this.role,
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      mode: data.mode.present ? data.mode.value : this.mode,
      fromStopId: data.fromStopId.present
          ? data.fromStopId.value
          : this.fromStopId,
      fromName: data.fromName.present ? data.fromName.value : this.fromName,
      fromLat: data.fromLat.present ? data.fromLat.value : this.fromLat,
      fromLon: data.fromLon.present ? data.fromLon.value : this.fromLon,
      fromScheduledTrack: data.fromScheduledTrack.present
          ? data.fromScheduledTrack.value
          : this.fromScheduledTrack,
      fromActualTrack: data.fromActualTrack.present
          ? data.fromActualTrack.value
          : this.fromActualTrack,
      toStopId: data.toStopId.present ? data.toStopId.value : this.toStopId,
      toName: data.toName.present ? data.toName.value : this.toName,
      toLat: data.toLat.present ? data.toLat.value : this.toLat,
      toLon: data.toLon.present ? data.toLon.value : this.toLon,
      toScheduledTrack: data.toScheduledTrack.present
          ? data.toScheduledTrack.value
          : this.toScheduledTrack,
      toActualTrack: data.toActualTrack.present
          ? data.toActualTrack.value
          : this.toActualTrack,
      scheduledDeparture: data.scheduledDeparture.present
          ? data.scheduledDeparture.value
          : this.scheduledDeparture,
      actualDeparture: data.actualDeparture.present
          ? data.actualDeparture.value
          : this.actualDeparture,
      scheduledArrival: data.scheduledArrival.present
          ? data.scheduledArrival.value
          : this.scheduledArrival,
      actualArrival: data.actualArrival.present
          ? data.actualArrival.value
          : this.actualArrival,
      routeShortName: data.routeShortName.present
          ? data.routeShortName.value
          : this.routeShortName,
      tripShortName: data.tripShortName.present
          ? data.tripShortName.value
          : this.tripShortName,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      headsign: data.headsign.present ? data.headsign.value : this.headsign,
      cancelled: data.cancelled.present ? data.cancelled.value : this.cancelled,
      trafficCategory: data.trafficCategory.present
          ? data.trafficCategory.value
          : this.trafficCategory,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      legPolyline: data.legPolyline.present
          ? data.legPolyline.value
          : this.legPolyline,
      interruptionClassification: data.interruptionClassification.present
          ? data.interruptionClassification.value
          : this.interruptionClassification,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JourneyLeg(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('role: $role, ')
          ..write('sequence: $sequence, ')
          ..write('mode: $mode, ')
          ..write('fromStopId: $fromStopId, ')
          ..write('fromName: $fromName, ')
          ..write('fromLat: $fromLat, ')
          ..write('fromLon: $fromLon, ')
          ..write('fromScheduledTrack: $fromScheduledTrack, ')
          ..write('fromActualTrack: $fromActualTrack, ')
          ..write('toStopId: $toStopId, ')
          ..write('toName: $toName, ')
          ..write('toLat: $toLat, ')
          ..write('toLon: $toLon, ')
          ..write('toScheduledTrack: $toScheduledTrack, ')
          ..write('toActualTrack: $toActualTrack, ')
          ..write('scheduledDeparture: $scheduledDeparture, ')
          ..write('actualDeparture: $actualDeparture, ')
          ..write('scheduledArrival: $scheduledArrival, ')
          ..write('actualArrival: $actualArrival, ')
          ..write('routeShortName: $routeShortName, ')
          ..write('tripShortName: $tripShortName, ')
          ..write('displayName: $displayName, ')
          ..write('headsign: $headsign, ')
          ..write('cancelled: $cancelled, ')
          ..write('trafficCategory: $trafficCategory, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('legPolyline: $legPolyline, ')
          ..write('interruptionClassification: $interruptionClassification')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    journeyId,
    role,
    sequence,
    mode,
    fromStopId,
    fromName,
    fromLat,
    fromLon,
    fromScheduledTrack,
    fromActualTrack,
    toStopId,
    toName,
    toLat,
    toLon,
    toScheduledTrack,
    toActualTrack,
    scheduledDeparture,
    actualDeparture,
    scheduledArrival,
    actualArrival,
    routeShortName,
    tripShortName,
    displayName,
    headsign,
    cancelled,
    trafficCategory,
    distanceMeters,
    legPolyline,
    interruptionClassification,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JourneyLeg &&
          other.id == this.id &&
          other.journeyId == this.journeyId &&
          other.role == this.role &&
          other.sequence == this.sequence &&
          other.mode == this.mode &&
          other.fromStopId == this.fromStopId &&
          other.fromName == this.fromName &&
          other.fromLat == this.fromLat &&
          other.fromLon == this.fromLon &&
          other.fromScheduledTrack == this.fromScheduledTrack &&
          other.fromActualTrack == this.fromActualTrack &&
          other.toStopId == this.toStopId &&
          other.toName == this.toName &&
          other.toLat == this.toLat &&
          other.toLon == this.toLon &&
          other.toScheduledTrack == this.toScheduledTrack &&
          other.toActualTrack == this.toActualTrack &&
          other.scheduledDeparture == this.scheduledDeparture &&
          other.actualDeparture == this.actualDeparture &&
          other.scheduledArrival == this.scheduledArrival &&
          other.actualArrival == this.actualArrival &&
          other.routeShortName == this.routeShortName &&
          other.tripShortName == this.tripShortName &&
          other.displayName == this.displayName &&
          other.headsign == this.headsign &&
          other.cancelled == this.cancelled &&
          other.trafficCategory == this.trafficCategory &&
          other.distanceMeters == this.distanceMeters &&
          other.legPolyline == this.legPolyline &&
          other.interruptionClassification == this.interruptionClassification);
}

class JourneyLegsCompanion extends UpdateCompanion<JourneyLeg> {
  final Value<int> id;
  final Value<String> journeyId;
  final Value<JourneyLegRole> role;
  final Value<int> sequence;
  final Value<String> mode;
  final Value<String?> fromStopId;
  final Value<String> fromName;
  final Value<double> fromLat;
  final Value<double> fromLon;
  final Value<String?> fromScheduledTrack;
  final Value<String?> fromActualTrack;
  final Value<String?> toStopId;
  final Value<String> toName;
  final Value<double> toLat;
  final Value<double> toLon;
  final Value<String?> toScheduledTrack;
  final Value<String?> toActualTrack;
  final Value<DateTime> scheduledDeparture;
  final Value<DateTime?> actualDeparture;
  final Value<DateTime> scheduledArrival;
  final Value<DateTime?> actualArrival;
  final Value<String?> routeShortName;
  final Value<String?> tripShortName;
  final Value<String?> displayName;
  final Value<String?> headsign;
  final Value<bool?> cancelled;
  final Value<String?> trafficCategory;
  final Value<double?> distanceMeters;
  final Value<String?> legPolyline;
  final Value<LegInterruptionClassification?> interruptionClassification;
  const JourneyLegsCompanion({
    this.id = const Value.absent(),
    this.journeyId = const Value.absent(),
    this.role = const Value.absent(),
    this.sequence = const Value.absent(),
    this.mode = const Value.absent(),
    this.fromStopId = const Value.absent(),
    this.fromName = const Value.absent(),
    this.fromLat = const Value.absent(),
    this.fromLon = const Value.absent(),
    this.fromScheduledTrack = const Value.absent(),
    this.fromActualTrack = const Value.absent(),
    this.toStopId = const Value.absent(),
    this.toName = const Value.absent(),
    this.toLat = const Value.absent(),
    this.toLon = const Value.absent(),
    this.toScheduledTrack = const Value.absent(),
    this.toActualTrack = const Value.absent(),
    this.scheduledDeparture = const Value.absent(),
    this.actualDeparture = const Value.absent(),
    this.scheduledArrival = const Value.absent(),
    this.actualArrival = const Value.absent(),
    this.routeShortName = const Value.absent(),
    this.tripShortName = const Value.absent(),
    this.displayName = const Value.absent(),
    this.headsign = const Value.absent(),
    this.cancelled = const Value.absent(),
    this.trafficCategory = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.legPolyline = const Value.absent(),
    this.interruptionClassification = const Value.absent(),
  });
  JourneyLegsCompanion.insert({
    this.id = const Value.absent(),
    required String journeyId,
    required JourneyLegRole role,
    required int sequence,
    required String mode,
    this.fromStopId = const Value.absent(),
    required String fromName,
    required double fromLat,
    required double fromLon,
    this.fromScheduledTrack = const Value.absent(),
    this.fromActualTrack = const Value.absent(),
    this.toStopId = const Value.absent(),
    required String toName,
    required double toLat,
    required double toLon,
    this.toScheduledTrack = const Value.absent(),
    this.toActualTrack = const Value.absent(),
    required DateTime scheduledDeparture,
    this.actualDeparture = const Value.absent(),
    required DateTime scheduledArrival,
    this.actualArrival = const Value.absent(),
    this.routeShortName = const Value.absent(),
    this.tripShortName = const Value.absent(),
    this.displayName = const Value.absent(),
    this.headsign = const Value.absent(),
    this.cancelled = const Value.absent(),
    this.trafficCategory = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.legPolyline = const Value.absent(),
    this.interruptionClassification = const Value.absent(),
  }) : journeyId = Value(journeyId),
       role = Value(role),
       sequence = Value(sequence),
       mode = Value(mode),
       fromName = Value(fromName),
       fromLat = Value(fromLat),
       fromLon = Value(fromLon),
       toName = Value(toName),
       toLat = Value(toLat),
       toLon = Value(toLon),
       scheduledDeparture = Value(scheduledDeparture),
       scheduledArrival = Value(scheduledArrival);
  static Insertable<JourneyLeg> custom({
    Expression<int>? id,
    Expression<String>? journeyId,
    Expression<String>? role,
    Expression<int>? sequence,
    Expression<String>? mode,
    Expression<String>? fromStopId,
    Expression<String>? fromName,
    Expression<double>? fromLat,
    Expression<double>? fromLon,
    Expression<String>? fromScheduledTrack,
    Expression<String>? fromActualTrack,
    Expression<String>? toStopId,
    Expression<String>? toName,
    Expression<double>? toLat,
    Expression<double>? toLon,
    Expression<String>? toScheduledTrack,
    Expression<String>? toActualTrack,
    Expression<DateTime>? scheduledDeparture,
    Expression<DateTime>? actualDeparture,
    Expression<DateTime>? scheduledArrival,
    Expression<DateTime>? actualArrival,
    Expression<String>? routeShortName,
    Expression<String>? tripShortName,
    Expression<String>? displayName,
    Expression<String>? headsign,
    Expression<bool>? cancelled,
    Expression<String>? trafficCategory,
    Expression<double>? distanceMeters,
    Expression<String>? legPolyline,
    Expression<String>? interruptionClassification,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (journeyId != null) 'journey_id': journeyId,
      if (role != null) 'role': role,
      if (sequence != null) 'sequence': sequence,
      if (mode != null) 'mode': mode,
      if (fromStopId != null) 'from_stop_id': fromStopId,
      if (fromName != null) 'from_name': fromName,
      if (fromLat != null) 'from_lat': fromLat,
      if (fromLon != null) 'from_lon': fromLon,
      if (fromScheduledTrack != null)
        'from_scheduled_track': fromScheduledTrack,
      if (fromActualTrack != null) 'from_actual_track': fromActualTrack,
      if (toStopId != null) 'to_stop_id': toStopId,
      if (toName != null) 'to_name': toName,
      if (toLat != null) 'to_lat': toLat,
      if (toLon != null) 'to_lon': toLon,
      if (toScheduledTrack != null) 'to_scheduled_track': toScheduledTrack,
      if (toActualTrack != null) 'to_actual_track': toActualTrack,
      if (scheduledDeparture != null) 'scheduled_departure': scheduledDeparture,
      if (actualDeparture != null) 'actual_departure': actualDeparture,
      if (scheduledArrival != null) 'scheduled_arrival': scheduledArrival,
      if (actualArrival != null) 'actual_arrival': actualArrival,
      if (routeShortName != null) 'route_short_name': routeShortName,
      if (tripShortName != null) 'trip_short_name': tripShortName,
      if (displayName != null) 'display_name': displayName,
      if (headsign != null) 'headsign': headsign,
      if (cancelled != null) 'cancelled': cancelled,
      if (trafficCategory != null) 'traffic_category': trafficCategory,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (legPolyline != null) 'leg_polyline': legPolyline,
      if (interruptionClassification != null)
        'interruption_classification': interruptionClassification,
    });
  }

  JourneyLegsCompanion copyWith({
    Value<int>? id,
    Value<String>? journeyId,
    Value<JourneyLegRole>? role,
    Value<int>? sequence,
    Value<String>? mode,
    Value<String?>? fromStopId,
    Value<String>? fromName,
    Value<double>? fromLat,
    Value<double>? fromLon,
    Value<String?>? fromScheduledTrack,
    Value<String?>? fromActualTrack,
    Value<String?>? toStopId,
    Value<String>? toName,
    Value<double>? toLat,
    Value<double>? toLon,
    Value<String?>? toScheduledTrack,
    Value<String?>? toActualTrack,
    Value<DateTime>? scheduledDeparture,
    Value<DateTime?>? actualDeparture,
    Value<DateTime>? scheduledArrival,
    Value<DateTime?>? actualArrival,
    Value<String?>? routeShortName,
    Value<String?>? tripShortName,
    Value<String?>? displayName,
    Value<String?>? headsign,
    Value<bool?>? cancelled,
    Value<String?>? trafficCategory,
    Value<double?>? distanceMeters,
    Value<String?>? legPolyline,
    Value<LegInterruptionClassification?>? interruptionClassification,
  }) {
    return JourneyLegsCompanion(
      id: id ?? this.id,
      journeyId: journeyId ?? this.journeyId,
      role: role ?? this.role,
      sequence: sequence ?? this.sequence,
      mode: mode ?? this.mode,
      fromStopId: fromStopId ?? this.fromStopId,
      fromName: fromName ?? this.fromName,
      fromLat: fromLat ?? this.fromLat,
      fromLon: fromLon ?? this.fromLon,
      fromScheduledTrack: fromScheduledTrack ?? this.fromScheduledTrack,
      fromActualTrack: fromActualTrack ?? this.fromActualTrack,
      toStopId: toStopId ?? this.toStopId,
      toName: toName ?? this.toName,
      toLat: toLat ?? this.toLat,
      toLon: toLon ?? this.toLon,
      toScheduledTrack: toScheduledTrack ?? this.toScheduledTrack,
      toActualTrack: toActualTrack ?? this.toActualTrack,
      scheduledDeparture: scheduledDeparture ?? this.scheduledDeparture,
      actualDeparture: actualDeparture ?? this.actualDeparture,
      scheduledArrival: scheduledArrival ?? this.scheduledArrival,
      actualArrival: actualArrival ?? this.actualArrival,
      routeShortName: routeShortName ?? this.routeShortName,
      tripShortName: tripShortName ?? this.tripShortName,
      displayName: displayName ?? this.displayName,
      headsign: headsign ?? this.headsign,
      cancelled: cancelled ?? this.cancelled,
      trafficCategory: trafficCategory ?? this.trafficCategory,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      legPolyline: legPolyline ?? this.legPolyline,
      interruptionClassification:
          interruptionClassification ?? this.interruptionClassification,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (journeyId.present) {
      map['journey_id'] = Variable<String>(journeyId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(
        $JourneyLegsTable.$converterrole.toSql(role.value),
      );
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (fromStopId.present) {
      map['from_stop_id'] = Variable<String>(fromStopId.value);
    }
    if (fromName.present) {
      map['from_name'] = Variable<String>(fromName.value);
    }
    if (fromLat.present) {
      map['from_lat'] = Variable<double>(fromLat.value);
    }
    if (fromLon.present) {
      map['from_lon'] = Variable<double>(fromLon.value);
    }
    if (fromScheduledTrack.present) {
      map['from_scheduled_track'] = Variable<String>(fromScheduledTrack.value);
    }
    if (fromActualTrack.present) {
      map['from_actual_track'] = Variable<String>(fromActualTrack.value);
    }
    if (toStopId.present) {
      map['to_stop_id'] = Variable<String>(toStopId.value);
    }
    if (toName.present) {
      map['to_name'] = Variable<String>(toName.value);
    }
    if (toLat.present) {
      map['to_lat'] = Variable<double>(toLat.value);
    }
    if (toLon.present) {
      map['to_lon'] = Variable<double>(toLon.value);
    }
    if (toScheduledTrack.present) {
      map['to_scheduled_track'] = Variable<String>(toScheduledTrack.value);
    }
    if (toActualTrack.present) {
      map['to_actual_track'] = Variable<String>(toActualTrack.value);
    }
    if (scheduledDeparture.present) {
      map['scheduled_departure'] = Variable<DateTime>(scheduledDeparture.value);
    }
    if (actualDeparture.present) {
      map['actual_departure'] = Variable<DateTime>(actualDeparture.value);
    }
    if (scheduledArrival.present) {
      map['scheduled_arrival'] = Variable<DateTime>(scheduledArrival.value);
    }
    if (actualArrival.present) {
      map['actual_arrival'] = Variable<DateTime>(actualArrival.value);
    }
    if (routeShortName.present) {
      map['route_short_name'] = Variable<String>(routeShortName.value);
    }
    if (tripShortName.present) {
      map['trip_short_name'] = Variable<String>(tripShortName.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (headsign.present) {
      map['headsign'] = Variable<String>(headsign.value);
    }
    if (cancelled.present) {
      map['cancelled'] = Variable<bool>(cancelled.value);
    }
    if (trafficCategory.present) {
      map['traffic_category'] = Variable<String>(trafficCategory.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<double>(distanceMeters.value);
    }
    if (legPolyline.present) {
      map['leg_polyline'] = Variable<String>(legPolyline.value);
    }
    if (interruptionClassification.present) {
      map['interruption_classification'] = Variable<String>(
        $JourneyLegsTable.$converterinterruptionClassificationn.toSql(
          interruptionClassification.value,
        ),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JourneyLegsCompanion(')
          ..write('id: $id, ')
          ..write('journeyId: $journeyId, ')
          ..write('role: $role, ')
          ..write('sequence: $sequence, ')
          ..write('mode: $mode, ')
          ..write('fromStopId: $fromStopId, ')
          ..write('fromName: $fromName, ')
          ..write('fromLat: $fromLat, ')
          ..write('fromLon: $fromLon, ')
          ..write('fromScheduledTrack: $fromScheduledTrack, ')
          ..write('fromActualTrack: $fromActualTrack, ')
          ..write('toStopId: $toStopId, ')
          ..write('toName: $toName, ')
          ..write('toLat: $toLat, ')
          ..write('toLon: $toLon, ')
          ..write('toScheduledTrack: $toScheduledTrack, ')
          ..write('toActualTrack: $toActualTrack, ')
          ..write('scheduledDeparture: $scheduledDeparture, ')
          ..write('actualDeparture: $actualDeparture, ')
          ..write('scheduledArrival: $scheduledArrival, ')
          ..write('actualArrival: $actualArrival, ')
          ..write('routeShortName: $routeShortName, ')
          ..write('tripShortName: $tripShortName, ')
          ..write('displayName: $displayName, ')
          ..write('headsign: $headsign, ')
          ..write('cancelled: $cancelled, ')
          ..write('trafficCategory: $trafficCategory, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('legPolyline: $legPolyline, ')
          ..write('interruptionClassification: $interruptionClassification')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FavoriteStopsTable favoriteStops = $FavoriteStopsTable(this);
  late final $JourneysTable journeys = $JourneysTable(this);
  late final $JourneyLegsTable journeyLegs = $JourneyLegsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    favoriteStops,
    journeys,
    journeyLegs,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'journeys',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('journey_legs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$FavoriteStopsTableCreateCompanionBuilder =
    FavoriteStopsCompanion Function({
      required String stopId,
      required String name,
      required double lat,
      required double lon,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$FavoriteStopsTableUpdateCompanionBuilder =
    FavoriteStopsCompanion Function({
      Value<String> stopId,
      Value<String> name,
      Value<double> lat,
      Value<double> lon,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$FavoriteStopsTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteStopsTable> {
  $$FavoriteStopsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get stopId => $composableBuilder(
    column: $table.stopId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoriteStopsTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteStopsTable> {
  $$FavoriteStopsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get stopId => $composableBuilder(
    column: $table.stopId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoriteStopsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteStopsTable> {
  $$FavoriteStopsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get stopId =>
      $composableBuilder(column: $table.stopId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lon =>
      $composableBuilder(column: $table.lon, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FavoriteStopsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteStopsTable,
          FavoriteStop,
          $$FavoriteStopsTableFilterComposer,
          $$FavoriteStopsTableOrderingComposer,
          $$FavoriteStopsTableAnnotationComposer,
          $$FavoriteStopsTableCreateCompanionBuilder,
          $$FavoriteStopsTableUpdateCompanionBuilder,
          (
            FavoriteStop,
            BaseReferences<_$AppDatabase, $FavoriteStopsTable, FavoriteStop>,
          ),
          FavoriteStop,
          PrefetchHooks Function()
        > {
  $$FavoriteStopsTableTableManager(_$AppDatabase db, $FavoriteStopsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteStopsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteStopsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteStopsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> stopId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lon = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoriteStopsCompanion(
                stopId: stopId,
                name: name,
                lat: lat,
                lon: lon,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String stopId,
                required String name,
                required double lat,
                required double lon,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => FavoriteStopsCompanion.insert(
                stopId: stopId,
                name: name,
                lat: lat,
                lon: lon,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoriteStopsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoriteStopsTable,
      FavoriteStop,
      $$FavoriteStopsTableFilterComposer,
      $$FavoriteStopsTableOrderingComposer,
      $$FavoriteStopsTableAnnotationComposer,
      $$FavoriteStopsTableCreateCompanionBuilder,
      $$FavoriteStopsTableUpdateCompanionBuilder,
      (
        FavoriteStop,
        BaseReferences<_$AppDatabase, $FavoriteStopsTable, FavoriteStop>,
      ),
      FavoriteStop,
      PrefetchHooks Function()
    >;
typedef $$JourneysTableCreateCompanionBuilder = JourneysCompanion Function({
  required String id,
  required JourneyStatus status,
  required DateTime createdAt,
  Value<DateTime?> startedAt,
  Value<DateTime?> completedAt,
  required DateTime baselineDeparture,
  required DateTime baselineArrival,
  Value<DateTime?> actualArrival,
  Value<bool> hasRealtimeData,
  Value<String?> matchedPolyline,
  required String originStopId,
  required String originName,
  required String destinationStopId,
  required String destinationName,
  required String journeyDate,
  Value<String?> sourceItineraryId,
  Value<bool> alarmFired,
  Value<int> rowid,
});
typedef $$JourneysTableUpdateCompanionBuilder = JourneysCompanion Function({
  Value<String> id,
  Value<JourneyStatus> status,
  Value<DateTime> createdAt,
  Value<DateTime?> startedAt,
  Value<DateTime?> completedAt,
  Value<DateTime> baselineDeparture,
  Value<DateTime> baselineArrival,
  Value<DateTime?> actualArrival,
  Value<bool> hasRealtimeData,
  Value<String?> matchedPolyline,
  Value<String> originStopId,
  Value<String> originName,
  Value<String> destinationStopId,
  Value<String> destinationName,
  Value<String> journeyDate,
  Value<String?> sourceItineraryId,
  Value<bool> alarmFired,
  Value<int> rowid,
});

final class $$JourneysTableReferences
    extends BaseReferences<_$AppDatabase, $JourneysTable, Journey> {
  $$JourneysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$JourneyLegsTable, List<JourneyLeg>>
  _journeyLegsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.journeyLegs,
    aliasName: 'journeys__id__journey_legs__journey_id',
  );

  $$JourneyLegsTableProcessedTableManager get journeyLegsRefs {
    final manager = $$JourneyLegsTableTableManager(
      $_db,
      $_db.journeyLegs,
    ).filter((f) => f.journeyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_journeyLegsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$JourneysTableFilterComposer
    extends Composer<_$AppDatabase, $JourneysTable> {
  $$JourneysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<JourneyStatus, JourneyStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get baselineDeparture => $composableBuilder(
    column: $table.baselineDeparture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get baselineArrival => $composableBuilder(
    column: $table.baselineArrival,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualArrival => $composableBuilder(
    column: $table.actualArrival,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasRealtimeData => $composableBuilder(
    column: $table.hasRealtimeData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matchedPolyline => $composableBuilder(
    column: $table.matchedPolyline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originStopId => $composableBuilder(
    column: $table.originStopId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originName => $composableBuilder(
    column: $table.originName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationStopId => $composableBuilder(
    column: $table.destinationStopId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destinationName => $composableBuilder(
    column: $table.destinationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get journeyDate => $composableBuilder(
    column: $table.journeyDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceItineraryId => $composableBuilder(
    column: $table.sourceItineraryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alarmFired => $composableBuilder(
    column: $table.alarmFired,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> journeyLegsRefs(
    Expression<bool> Function($$JourneyLegsTableFilterComposer f) f,
  ) {
    final $$JourneyLegsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journeyLegs,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JourneyLegsTableFilterComposer(
            $db: $db,
            $table: $db.journeyLegs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JourneysTableOrderingComposer
    extends Composer<_$AppDatabase, $JourneysTable> {
  $$JourneysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get baselineDeparture => $composableBuilder(
    column: $table.baselineDeparture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get baselineArrival => $composableBuilder(
    column: $table.baselineArrival,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualArrival => $composableBuilder(
    column: $table.actualArrival,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasRealtimeData => $composableBuilder(
    column: $table.hasRealtimeData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matchedPolyline => $composableBuilder(
    column: $table.matchedPolyline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originStopId => $composableBuilder(
    column: $table.originStopId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originName => $composableBuilder(
    column: $table.originName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationStopId => $composableBuilder(
    column: $table.destinationStopId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destinationName => $composableBuilder(
    column: $table.destinationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get journeyDate => $composableBuilder(
    column: $table.journeyDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceItineraryId => $composableBuilder(
    column: $table.sourceItineraryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alarmFired => $composableBuilder(
    column: $table.alarmFired,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JourneysTableAnnotationComposer
    extends Composer<_$AppDatabase, $JourneysTable> {
  $$JourneysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<JourneyStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get baselineDeparture => $composableBuilder(
    column: $table.baselineDeparture,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get baselineArrival => $composableBuilder(
    column: $table.baselineArrival,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get actualArrival => $composableBuilder(
    column: $table.actualArrival,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasRealtimeData => $composableBuilder(
    column: $table.hasRealtimeData,
    builder: (column) => column,
  );

  GeneratedColumn<String> get matchedPolyline => $composableBuilder(
    column: $table.matchedPolyline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originStopId => $composableBuilder(
    column: $table.originStopId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originName => $composableBuilder(
    column: $table.originName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationStopId => $composableBuilder(
    column: $table.destinationStopId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get destinationName => $composableBuilder(
    column: $table.destinationName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get journeyDate => $composableBuilder(
    column: $table.journeyDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceItineraryId => $composableBuilder(
    column: $table.sourceItineraryId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get alarmFired => $composableBuilder(
    column: $table.alarmFired,
    builder: (column) => column,
  );

  Expression<T> journeyLegsRefs<T extends Object>(
    Expression<T> Function($$JourneyLegsTableAnnotationComposer a) f,
  ) {
    final $$JourneyLegsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.journeyLegs,
      getReferencedColumn: (t) => t.journeyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JourneyLegsTableAnnotationComposer(
            $db: $db,
            $table: $db.journeyLegs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$JourneysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JourneysTable,
          Journey,
          $$JourneysTableFilterComposer,
          $$JourneysTableOrderingComposer,
          $$JourneysTableAnnotationComposer,
          $$JourneysTableCreateCompanionBuilder,
          $$JourneysTableUpdateCompanionBuilder,
          (Journey, $$JourneysTableReferences),
          Journey,
          PrefetchHooks Function({bool journeyLegsRefs})
        > {
  $$JourneysTableTableManager(_$AppDatabase db, $JourneysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JourneysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JourneysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JourneysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<JourneyStatus> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<DateTime> baselineDeparture = const Value.absent(),
                Value<DateTime> baselineArrival = const Value.absent(),
                Value<DateTime?> actualArrival = const Value.absent(),
                Value<bool> hasRealtimeData = const Value.absent(),
                Value<String?> matchedPolyline = const Value.absent(),
                Value<String> originStopId = const Value.absent(),
                Value<String> originName = const Value.absent(),
                Value<String> destinationStopId = const Value.absent(),
                Value<String> destinationName = const Value.absent(),
                Value<String> journeyDate = const Value.absent(),
                Value<String?> sourceItineraryId = const Value.absent(),
                Value<bool> alarmFired = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JourneysCompanion(
                id: id,
                status: status,
                createdAt: createdAt,
                startedAt: startedAt,
                completedAt: completedAt,
                baselineDeparture: baselineDeparture,
                baselineArrival: baselineArrival,
                actualArrival: actualArrival,
                hasRealtimeData: hasRealtimeData,
                matchedPolyline: matchedPolyline,
                originStopId: originStopId,
                originName: originName,
                destinationStopId: destinationStopId,
                destinationName: destinationName,
                journeyDate: journeyDate,
                sourceItineraryId: sourceItineraryId,
                alarmFired: alarmFired,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required JourneyStatus status,
                required DateTime createdAt,
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required DateTime baselineDeparture,
                required DateTime baselineArrival,
                Value<DateTime?> actualArrival = const Value.absent(),
                Value<bool> hasRealtimeData = const Value.absent(),
                Value<String?> matchedPolyline = const Value.absent(),
                required String originStopId,
                required String originName,
                required String destinationStopId,
                required String destinationName,
                required String journeyDate,
                Value<String?> sourceItineraryId = const Value.absent(),
                Value<bool> alarmFired = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JourneysCompanion.insert(
                id: id,
                status: status,
                createdAt: createdAt,
                startedAt: startedAt,
                completedAt: completedAt,
                baselineDeparture: baselineDeparture,
                baselineArrival: baselineArrival,
                actualArrival: actualArrival,
                hasRealtimeData: hasRealtimeData,
                matchedPolyline: matchedPolyline,
                originStopId: originStopId,
                originName: originName,
                destinationStopId: destinationStopId,
                destinationName: destinationName,
                journeyDate: journeyDate,
                sourceItineraryId: sourceItineraryId,
                alarmFired: alarmFired,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$JourneysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journeyLegsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (journeyLegsRefs) db.journeyLegs],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (journeyLegsRefs)
                    await $_getPrefetchedData<
                      Journey,
                      $JourneysTable,
                      JourneyLeg
                    >(
                      currentTable: table,
                      referencedTable: $$JourneysTableReferences
                          ._journeyLegsRefsTable(db),
                      managerFromTypedResult: (p0) => $$JourneysTableReferences(
                        db,
                        table,
                        p0,
                      ).journeyLegsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.journeyId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$JourneysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JourneysTable,
      Journey,
      $$JourneysTableFilterComposer,
      $$JourneysTableOrderingComposer,
      $$JourneysTableAnnotationComposer,
      $$JourneysTableCreateCompanionBuilder,
      $$JourneysTableUpdateCompanionBuilder,
      (Journey, $$JourneysTableReferences),
      Journey,
      PrefetchHooks Function({bool journeyLegsRefs})
    >;
typedef $$JourneyLegsTableCreateCompanionBuilder =
    JourneyLegsCompanion Function({
      Value<int> id,
      required String journeyId,
      required JourneyLegRole role,
      required int sequence,
      required String mode,
      Value<String?> fromStopId,
      required String fromName,
      required double fromLat,
      required double fromLon,
      Value<String?> fromScheduledTrack,
      Value<String?> fromActualTrack,
      Value<String?> toStopId,
      required String toName,
      required double toLat,
      required double toLon,
      Value<String?> toScheduledTrack,
      Value<String?> toActualTrack,
      required DateTime scheduledDeparture,
      Value<DateTime?> actualDeparture,
      required DateTime scheduledArrival,
      Value<DateTime?> actualArrival,
      Value<String?> routeShortName,
      Value<String?> tripShortName,
      Value<String?> displayName,
      Value<String?> headsign,
      Value<bool?> cancelled,
      Value<String?> trafficCategory,
      Value<double?> distanceMeters,
      Value<String?> legPolyline,
      Value<LegInterruptionClassification?> interruptionClassification,
    });
typedef $$JourneyLegsTableUpdateCompanionBuilder =
    JourneyLegsCompanion Function({
      Value<int> id,
      Value<String> journeyId,
      Value<JourneyLegRole> role,
      Value<int> sequence,
      Value<String> mode,
      Value<String?> fromStopId,
      Value<String> fromName,
      Value<double> fromLat,
      Value<double> fromLon,
      Value<String?> fromScheduledTrack,
      Value<String?> fromActualTrack,
      Value<String?> toStopId,
      Value<String> toName,
      Value<double> toLat,
      Value<double> toLon,
      Value<String?> toScheduledTrack,
      Value<String?> toActualTrack,
      Value<DateTime> scheduledDeparture,
      Value<DateTime?> actualDeparture,
      Value<DateTime> scheduledArrival,
      Value<DateTime?> actualArrival,
      Value<String?> routeShortName,
      Value<String?> tripShortName,
      Value<String?> displayName,
      Value<String?> headsign,
      Value<bool?> cancelled,
      Value<String?> trafficCategory,
      Value<double?> distanceMeters,
      Value<String?> legPolyline,
      Value<LegInterruptionClassification?> interruptionClassification,
    });

final class $$JourneyLegsTableReferences
    extends BaseReferences<_$AppDatabase, $JourneyLegsTable, JourneyLeg> {
  $$JourneyLegsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $JourneysTable _journeyIdTable(_$AppDatabase db) =>
      db.journeys.createAlias('journey_legs__journey_id__journeys__id');

  $$JourneysTableProcessedTableManager get journeyId {
    final $_column = $_itemColumn<String>('journey_id')!;

    final manager = $$JourneysTableTableManager(
      $_db,
      $_db.journeys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_journeyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$JourneyLegsTableFilterComposer
    extends Composer<_$AppDatabase, $JourneyLegsTable> {
  $$JourneyLegsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<JourneyLegRole, JourneyLegRole, String>
  get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromStopId => $composableBuilder(
    column: $table.fromStopId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fromLat => $composableBuilder(
    column: $table.fromLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fromLon => $composableBuilder(
    column: $table.fromLon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromScheduledTrack => $composableBuilder(
    column: $table.fromScheduledTrack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromActualTrack => $composableBuilder(
    column: $table.fromActualTrack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toStopId => $composableBuilder(
    column: $table.toStopId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toName => $composableBuilder(
    column: $table.toName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get toLat => $composableBuilder(
    column: $table.toLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get toLon => $composableBuilder(
    column: $table.toLon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toScheduledTrack => $composableBuilder(
    column: $table.toScheduledTrack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toActualTrack => $composableBuilder(
    column: $table.toActualTrack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledDeparture => $composableBuilder(
    column: $table.scheduledDeparture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualDeparture => $composableBuilder(
    column: $table.actualDeparture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledArrival => $composableBuilder(
    column: $table.scheduledArrival,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualArrival => $composableBuilder(
    column: $table.actualArrival,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get routeShortName => $composableBuilder(
    column: $table.routeShortName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripShortName => $composableBuilder(
    column: $table.tripShortName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headsign => $composableBuilder(
    column: $table.headsign,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get cancelled => $composableBuilder(
    column: $table.cancelled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trafficCategory => $composableBuilder(
    column: $table.trafficCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legPolyline => $composableBuilder(
    column: $table.legPolyline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    LegInterruptionClassification?,
    LegInterruptionClassification,
    String
  >
  get interruptionClassification => $composableBuilder(
    column: $table.interruptionClassification,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$JourneysTableFilterComposer get journeyId {
    final $$JourneysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JourneysTableFilterComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JourneyLegsTableOrderingComposer
    extends Composer<_$AppDatabase, $JourneyLegsTable> {
  $$JourneyLegsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromStopId => $composableBuilder(
    column: $table.fromStopId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fromLat => $composableBuilder(
    column: $table.fromLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fromLon => $composableBuilder(
    column: $table.fromLon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromScheduledTrack => $composableBuilder(
    column: $table.fromScheduledTrack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromActualTrack => $composableBuilder(
    column: $table.fromActualTrack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toStopId => $composableBuilder(
    column: $table.toStopId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toName => $composableBuilder(
    column: $table.toName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get toLat => $composableBuilder(
    column: $table.toLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get toLon => $composableBuilder(
    column: $table.toLon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toScheduledTrack => $composableBuilder(
    column: $table.toScheduledTrack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toActualTrack => $composableBuilder(
    column: $table.toActualTrack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledDeparture => $composableBuilder(
    column: $table.scheduledDeparture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualDeparture => $composableBuilder(
    column: $table.actualDeparture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledArrival => $composableBuilder(
    column: $table.scheduledArrival,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualArrival => $composableBuilder(
    column: $table.actualArrival,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get routeShortName => $composableBuilder(
    column: $table.routeShortName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripShortName => $composableBuilder(
    column: $table.tripShortName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headsign => $composableBuilder(
    column: $table.headsign,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cancelled => $composableBuilder(
    column: $table.cancelled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trafficCategory => $composableBuilder(
    column: $table.trafficCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get legPolyline => $composableBuilder(
    column: $table.legPolyline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interruptionClassification => $composableBuilder(
    column: $table.interruptionClassification,
    builder: (column) => ColumnOrderings(column),
  );

  $$JourneysTableOrderingComposer get journeyId {
    final $$JourneysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JourneysTableOrderingComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JourneyLegsTableAnnotationComposer
    extends Composer<_$AppDatabase, $JourneyLegsTable> {
  $$JourneyLegsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<JourneyLegRole, String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get fromStopId => $composableBuilder(
    column: $table.fromStopId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fromName =>
      $composableBuilder(column: $table.fromName, builder: (column) => column);

  GeneratedColumn<double> get fromLat =>
      $composableBuilder(column: $table.fromLat, builder: (column) => column);

  GeneratedColumn<double> get fromLon =>
      $composableBuilder(column: $table.fromLon, builder: (column) => column);

  GeneratedColumn<String> get fromScheduledTrack => $composableBuilder(
    column: $table.fromScheduledTrack,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fromActualTrack => $composableBuilder(
    column: $table.fromActualTrack,
    builder: (column) => column,
  );

  GeneratedColumn<String> get toStopId =>
      $composableBuilder(column: $table.toStopId, builder: (column) => column);

  GeneratedColumn<String> get toName =>
      $composableBuilder(column: $table.toName, builder: (column) => column);

  GeneratedColumn<double> get toLat =>
      $composableBuilder(column: $table.toLat, builder: (column) => column);

  GeneratedColumn<double> get toLon =>
      $composableBuilder(column: $table.toLon, builder: (column) => column);

  GeneratedColumn<String> get toScheduledTrack => $composableBuilder(
    column: $table.toScheduledTrack,
    builder: (column) => column,
  );

  GeneratedColumn<String> get toActualTrack => $composableBuilder(
    column: $table.toActualTrack,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get scheduledDeparture => $composableBuilder(
    column: $table.scheduledDeparture,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get actualDeparture => $composableBuilder(
    column: $table.actualDeparture,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get scheduledArrival => $composableBuilder(
    column: $table.scheduledArrival,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get actualArrival => $composableBuilder(
    column: $table.actualArrival,
    builder: (column) => column,
  );

  GeneratedColumn<String> get routeShortName => $composableBuilder(
    column: $table.routeShortName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tripShortName => $composableBuilder(
    column: $table.tripShortName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get headsign =>
      $composableBuilder(column: $table.headsign, builder: (column) => column);

  GeneratedColumn<bool> get cancelled =>
      $composableBuilder(column: $table.cancelled, builder: (column) => column);

  GeneratedColumn<String> get trafficCategory => $composableBuilder(
    column: $table.trafficCategory,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get legPolyline => $composableBuilder(
    column: $table.legPolyline,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LegInterruptionClassification?, String>
  get interruptionClassification => $composableBuilder(
    column: $table.interruptionClassification,
    builder: (column) => column,
  );

  $$JourneysTableAnnotationComposer get journeyId {
    final $$JourneysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.journeyId,
      referencedTable: $db.journeys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$JourneysTableAnnotationComposer(
            $db: $db,
            $table: $db.journeys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$JourneyLegsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JourneyLegsTable,
          JourneyLeg,
          $$JourneyLegsTableFilterComposer,
          $$JourneyLegsTableOrderingComposer,
          $$JourneyLegsTableAnnotationComposer,
          $$JourneyLegsTableCreateCompanionBuilder,
          $$JourneyLegsTableUpdateCompanionBuilder,
          (JourneyLeg, $$JourneyLegsTableReferences),
          JourneyLeg,
          PrefetchHooks Function({bool journeyId})
        > {
  $$JourneyLegsTableTableManager(_$AppDatabase db, $JourneyLegsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JourneyLegsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JourneyLegsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JourneyLegsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> journeyId = const Value.absent(),
                Value<JourneyLegRole> role = const Value.absent(),
                Value<int> sequence = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String?> fromStopId = const Value.absent(),
                Value<String> fromName = const Value.absent(),
                Value<double> fromLat = const Value.absent(),
                Value<double> fromLon = const Value.absent(),
                Value<String?> fromScheduledTrack = const Value.absent(),
                Value<String?> fromActualTrack = const Value.absent(),
                Value<String?> toStopId = const Value.absent(),
                Value<String> toName = const Value.absent(),
                Value<double> toLat = const Value.absent(),
                Value<double> toLon = const Value.absent(),
                Value<String?> toScheduledTrack = const Value.absent(),
                Value<String?> toActualTrack = const Value.absent(),
                Value<DateTime> scheduledDeparture = const Value.absent(),
                Value<DateTime?> actualDeparture = const Value.absent(),
                Value<DateTime> scheduledArrival = const Value.absent(),
                Value<DateTime?> actualArrival = const Value.absent(),
                Value<String?> routeShortName = const Value.absent(),
                Value<String?> tripShortName = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String?> headsign = const Value.absent(),
                Value<bool?> cancelled = const Value.absent(),
                Value<String?> trafficCategory = const Value.absent(),
                Value<double?> distanceMeters = const Value.absent(),
                Value<String?> legPolyline = const Value.absent(),
                Value<LegInterruptionClassification?>
                    interruptionClassification =
                    const Value.absent(),
              }) => JourneyLegsCompanion(
                id: id,
                journeyId: journeyId,
                role: role,
                sequence: sequence,
                mode: mode,
                fromStopId: fromStopId,
                fromName: fromName,
                fromLat: fromLat,
                fromLon: fromLon,
                fromScheduledTrack: fromScheduledTrack,
                fromActualTrack: fromActualTrack,
                toStopId: toStopId,
                toName: toName,
                toLat: toLat,
                toLon: toLon,
                toScheduledTrack: toScheduledTrack,
                toActualTrack: toActualTrack,
                scheduledDeparture: scheduledDeparture,
                actualDeparture: actualDeparture,
                scheduledArrival: scheduledArrival,
                actualArrival: actualArrival,
                routeShortName: routeShortName,
                tripShortName: tripShortName,
                displayName: displayName,
                headsign: headsign,
                cancelled: cancelled,
                trafficCategory: trafficCategory,
                distanceMeters: distanceMeters,
                legPolyline: legPolyline,
                interruptionClassification: interruptionClassification,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String journeyId,
                required JourneyLegRole role,
                required int sequence,
                required String mode,
                Value<String?> fromStopId = const Value.absent(),
                required String fromName,
                required double fromLat,
                required double fromLon,
                Value<String?> fromScheduledTrack = const Value.absent(),
                Value<String?> fromActualTrack = const Value.absent(),
                Value<String?> toStopId = const Value.absent(),
                required String toName,
                required double toLat,
                required double toLon,
                Value<String?> toScheduledTrack = const Value.absent(),
                Value<String?> toActualTrack = const Value.absent(),
                required DateTime scheduledDeparture,
                Value<DateTime?> actualDeparture = const Value.absent(),
                required DateTime scheduledArrival,
                Value<DateTime?> actualArrival = const Value.absent(),
                Value<String?> routeShortName = const Value.absent(),
                Value<String?> tripShortName = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String?> headsign = const Value.absent(),
                Value<bool?> cancelled = const Value.absent(),
                Value<String?> trafficCategory = const Value.absent(),
                Value<double?> distanceMeters = const Value.absent(),
                Value<String?> legPolyline = const Value.absent(),
                Value<LegInterruptionClassification?>
                    interruptionClassification =
                    const Value.absent(),
              }) => JourneyLegsCompanion.insert(
                id: id,
                journeyId: journeyId,
                role: role,
                sequence: sequence,
                mode: mode,
                fromStopId: fromStopId,
                fromName: fromName,
                fromLat: fromLat,
                fromLon: fromLon,
                fromScheduledTrack: fromScheduledTrack,
                fromActualTrack: fromActualTrack,
                toStopId: toStopId,
                toName: toName,
                toLat: toLat,
                toLon: toLon,
                toScheduledTrack: toScheduledTrack,
                toActualTrack: toActualTrack,
                scheduledDeparture: scheduledDeparture,
                actualDeparture: actualDeparture,
                scheduledArrival: scheduledArrival,
                actualArrival: actualArrival,
                routeShortName: routeShortName,
                tripShortName: tripShortName,
                displayName: displayName,
                headsign: headsign,
                cancelled: cancelled,
                trafficCategory: trafficCategory,
                distanceMeters: distanceMeters,
                legPolyline: legPolyline,
                interruptionClassification: interruptionClassification,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$JourneyLegsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({journeyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (journeyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.journeyId,
                        referencedTable: $$JourneyLegsTableReferences
                            ._journeyIdTable(db),
                        referencedColumn: $$JourneyLegsTableReferences
                            ._journeyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$JourneyLegsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JourneyLegsTable,
      JourneyLeg,
      $$JourneyLegsTableFilterComposer,
      $$JourneyLegsTableOrderingComposer,
      $$JourneyLegsTableAnnotationComposer,
      $$JourneyLegsTableCreateCompanionBuilder,
      $$JourneyLegsTableUpdateCompanionBuilder,
      (JourneyLeg, $$JourneyLegsTableReferences),
      JourneyLeg,
      PrefetchHooks Function({bool journeyId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FavoriteStopsTableTableManager get favoriteStops =>
      $$FavoriteStopsTableTableManager(_db, _db.favoriteStops);
  $$JourneysTableTableManager get journeys =>
      $$JourneysTableTableManager(_db, _db.journeys);
  $$JourneyLegsTableTableManager get journeyLegs =>
      $$JourneyLegsTableTableManager(_db, _db.journeyLegs);
}
