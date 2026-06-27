// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DailyLogDatabaseTable extends DailyLogDatabase
    with TableInfo<$DailyLogDatabaseTable, DailyLogDatabaseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyLogDatabaseTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waterGlassMeta = const VerificationMeta(
    'waterGlass',
  );
  @override
  late final GeneratedColumn<int> waterGlass = GeneratedColumn<int>(
    'water_glass',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepTimeMeta = const VerificationMeta(
    'sleepTime',
  );
  @override
  late final GeneratedColumn<int> sleepTime = GeneratedColumn<int>(
    'sleep_time',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _symptomsMeta = const VerificationMeta(
    'symptoms',
  );
  @override
  late final GeneratedColumn<String> symptoms = GeneratedColumn<String>(
    'symptoms',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _menstralUpdateMeta = const VerificationMeta(
    'menstralUpdate',
  );
  @override
  late final GeneratedColumn<int> menstralUpdate = GeneratedColumn<int>(
    'menstral_update',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exerciseInfoMeta = const VerificationMeta(
    'exerciseInfo',
  );
  @override
  late final GeneratedColumn<String> exerciseInfo = GeneratedColumn<String>(
    'exercise_info',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emojiInfoMeta = const VerificationMeta(
    'emojiInfo',
  );
  @override
  late final GeneratedColumn<String> emojiInfo = GeneratedColumn<String>(
    'emoji_info',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _todayMeta = const VerificationMeta('today');
  @override
  late final GeneratedColumn<DateTime> today = GeneratedColumn<DateTime>(
    'today',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mealModelMeta = const VerificationMeta(
    'mealModel',
  );
  @override
  late final GeneratedColumn<String> mealModel = GeneratedColumn<String>(
    'meal_model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    dateKey,
    waterGlass,
    sleepTime,
    weight,
    symptoms,
    menstralUpdate,
    exerciseInfo,
    emojiInfo,
    today,
    mealModel,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_log_database';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyLogDatabaseData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('water_glass')) {
      context.handle(
        _waterGlassMeta,
        waterGlass.isAcceptableOrUnknown(data['water_glass']!, _waterGlassMeta),
      );
    }
    if (data.containsKey('sleep_time')) {
      context.handle(
        _sleepTimeMeta,
        sleepTime.isAcceptableOrUnknown(data['sleep_time']!, _sleepTimeMeta),
      );
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    }
    if (data.containsKey('symptoms')) {
      context.handle(
        _symptomsMeta,
        symptoms.isAcceptableOrUnknown(data['symptoms']!, _symptomsMeta),
      );
    }
    if (data.containsKey('menstral_update')) {
      context.handle(
        _menstralUpdateMeta,
        menstralUpdate.isAcceptableOrUnknown(
          data['menstral_update']!,
          _menstralUpdateMeta,
        ),
      );
    }
    if (data.containsKey('exercise_info')) {
      context.handle(
        _exerciseInfoMeta,
        exerciseInfo.isAcceptableOrUnknown(
          data['exercise_info']!,
          _exerciseInfoMeta,
        ),
      );
    }
    if (data.containsKey('emoji_info')) {
      context.handle(
        _emojiInfoMeta,
        emojiInfo.isAcceptableOrUnknown(data['emoji_info']!, _emojiInfoMeta),
      );
    }
    if (data.containsKey('today')) {
      context.handle(
        _todayMeta,
        today.isAcceptableOrUnknown(data['today']!, _todayMeta),
      );
    }
    if (data.containsKey('meal_model')) {
      context.handle(
        _mealModelMeta,
        mealModel.isAcceptableOrUnknown(data['meal_model']!, _mealModelMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, dateKey};
  @override
  DailyLogDatabaseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyLogDatabaseData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      waterGlass: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_glass'],
      ),
      sleepTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_time'],
      ),
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      ),
      symptoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptoms'],
      ),
      menstralUpdate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}menstral_update'],
      ),
      exerciseInfo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_info'],
      ),
      emojiInfo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji_info'],
      ),
      today: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}today'],
      ),
      mealModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_model'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $DailyLogDatabaseTable createAlias(String alias) {
    return $DailyLogDatabaseTable(attachedDatabase, alias);
  }
}

class DailyLogDatabaseData extends DataClass
    implements Insertable<DailyLogDatabaseData> {
  final String userId;
  final String dateKey;
  final int? waterGlass;
  final int? sleepTime;
  final double? weight;
  final String? symptoms;
  final int? menstralUpdate;
  final String? exerciseInfo;
  final String? emojiInfo;
  final DateTime? today;
  final String? mealModel;
  final bool isSynced;
  const DailyLogDatabaseData({
    required this.userId,
    required this.dateKey,
    this.waterGlass,
    this.sleepTime,
    this.weight,
    this.symptoms,
    this.menstralUpdate,
    this.exerciseInfo,
    this.emojiInfo,
    this.today,
    this.mealModel,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['date_key'] = Variable<String>(dateKey);
    if (!nullToAbsent || waterGlass != null) {
      map['water_glass'] = Variable<int>(waterGlass);
    }
    if (!nullToAbsent || sleepTime != null) {
      map['sleep_time'] = Variable<int>(sleepTime);
    }
    if (!nullToAbsent || weight != null) {
      map['weight'] = Variable<double>(weight);
    }
    if (!nullToAbsent || symptoms != null) {
      map['symptoms'] = Variable<String>(symptoms);
    }
    if (!nullToAbsent || menstralUpdate != null) {
      map['menstral_update'] = Variable<int>(menstralUpdate);
    }
    if (!nullToAbsent || exerciseInfo != null) {
      map['exercise_info'] = Variable<String>(exerciseInfo);
    }
    if (!nullToAbsent || emojiInfo != null) {
      map['emoji_info'] = Variable<String>(emojiInfo);
    }
    if (!nullToAbsent || today != null) {
      map['today'] = Variable<DateTime>(today);
    }
    if (!nullToAbsent || mealModel != null) {
      map['meal_model'] = Variable<String>(mealModel);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  DailyLogDatabaseCompanion toCompanion(bool nullToAbsent) {
    return DailyLogDatabaseCompanion(
      userId: Value(userId),
      dateKey: Value(dateKey),
      waterGlass: waterGlass == null && nullToAbsent
          ? const Value.absent()
          : Value(waterGlass),
      sleepTime: sleepTime == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepTime),
      weight: weight == null && nullToAbsent
          ? const Value.absent()
          : Value(weight),
      symptoms: symptoms == null && nullToAbsent
          ? const Value.absent()
          : Value(symptoms),
      menstralUpdate: menstralUpdate == null && nullToAbsent
          ? const Value.absent()
          : Value(menstralUpdate),
      exerciseInfo: exerciseInfo == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseInfo),
      emojiInfo: emojiInfo == null && nullToAbsent
          ? const Value.absent()
          : Value(emojiInfo),
      today: today == null && nullToAbsent
          ? const Value.absent()
          : Value(today),
      mealModel: mealModel == null && nullToAbsent
          ? const Value.absent()
          : Value(mealModel),
      isSynced: Value(isSynced),
    );
  }

  factory DailyLogDatabaseData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyLogDatabaseData(
      userId: serializer.fromJson<String>(json['userId']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      waterGlass: serializer.fromJson<int?>(json['waterGlass']),
      sleepTime: serializer.fromJson<int?>(json['sleepTime']),
      weight: serializer.fromJson<double?>(json['weight']),
      symptoms: serializer.fromJson<String?>(json['symptoms']),
      menstralUpdate: serializer.fromJson<int?>(json['menstralUpdate']),
      exerciseInfo: serializer.fromJson<String?>(json['exerciseInfo']),
      emojiInfo: serializer.fromJson<String?>(json['emojiInfo']),
      today: serializer.fromJson<DateTime?>(json['today']),
      mealModel: serializer.fromJson<String?>(json['mealModel']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'dateKey': serializer.toJson<String>(dateKey),
      'waterGlass': serializer.toJson<int?>(waterGlass),
      'sleepTime': serializer.toJson<int?>(sleepTime),
      'weight': serializer.toJson<double?>(weight),
      'symptoms': serializer.toJson<String?>(symptoms),
      'menstralUpdate': serializer.toJson<int?>(menstralUpdate),
      'exerciseInfo': serializer.toJson<String?>(exerciseInfo),
      'emojiInfo': serializer.toJson<String?>(emojiInfo),
      'today': serializer.toJson<DateTime?>(today),
      'mealModel': serializer.toJson<String?>(mealModel),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  DailyLogDatabaseData copyWith({
    String? userId,
    String? dateKey,
    Value<int?> waterGlass = const Value.absent(),
    Value<int?> sleepTime = const Value.absent(),
    Value<double?> weight = const Value.absent(),
    Value<String?> symptoms = const Value.absent(),
    Value<int?> menstralUpdate = const Value.absent(),
    Value<String?> exerciseInfo = const Value.absent(),
    Value<String?> emojiInfo = const Value.absent(),
    Value<DateTime?> today = const Value.absent(),
    Value<String?> mealModel = const Value.absent(),
    bool? isSynced,
  }) => DailyLogDatabaseData(
    userId: userId ?? this.userId,
    dateKey: dateKey ?? this.dateKey,
    waterGlass: waterGlass.present ? waterGlass.value : this.waterGlass,
    sleepTime: sleepTime.present ? sleepTime.value : this.sleepTime,
    weight: weight.present ? weight.value : this.weight,
    symptoms: symptoms.present ? symptoms.value : this.symptoms,
    menstralUpdate: menstralUpdate.present
        ? menstralUpdate.value
        : this.menstralUpdate,
    exerciseInfo: exerciseInfo.present ? exerciseInfo.value : this.exerciseInfo,
    emojiInfo: emojiInfo.present ? emojiInfo.value : this.emojiInfo,
    today: today.present ? today.value : this.today,
    mealModel: mealModel.present ? mealModel.value : this.mealModel,
    isSynced: isSynced ?? this.isSynced,
  );
  DailyLogDatabaseData copyWithCompanion(DailyLogDatabaseCompanion data) {
    return DailyLogDatabaseData(
      userId: data.userId.present ? data.userId.value : this.userId,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      waterGlass: data.waterGlass.present
          ? data.waterGlass.value
          : this.waterGlass,
      sleepTime: data.sleepTime.present ? data.sleepTime.value : this.sleepTime,
      weight: data.weight.present ? data.weight.value : this.weight,
      symptoms: data.symptoms.present ? data.symptoms.value : this.symptoms,
      menstralUpdate: data.menstralUpdate.present
          ? data.menstralUpdate.value
          : this.menstralUpdate,
      exerciseInfo: data.exerciseInfo.present
          ? data.exerciseInfo.value
          : this.exerciseInfo,
      emojiInfo: data.emojiInfo.present ? data.emojiInfo.value : this.emojiInfo,
      today: data.today.present ? data.today.value : this.today,
      mealModel: data.mealModel.present ? data.mealModel.value : this.mealModel,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogDatabaseData(')
          ..write('userId: $userId, ')
          ..write('dateKey: $dateKey, ')
          ..write('waterGlass: $waterGlass, ')
          ..write('sleepTime: $sleepTime, ')
          ..write('weight: $weight, ')
          ..write('symptoms: $symptoms, ')
          ..write('menstralUpdate: $menstralUpdate, ')
          ..write('exerciseInfo: $exerciseInfo, ')
          ..write('emojiInfo: $emojiInfo, ')
          ..write('today: $today, ')
          ..write('mealModel: $mealModel, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    dateKey,
    waterGlass,
    sleepTime,
    weight,
    symptoms,
    menstralUpdate,
    exerciseInfo,
    emojiInfo,
    today,
    mealModel,
    isSynced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyLogDatabaseData &&
          other.userId == this.userId &&
          other.dateKey == this.dateKey &&
          other.waterGlass == this.waterGlass &&
          other.sleepTime == this.sleepTime &&
          other.weight == this.weight &&
          other.symptoms == this.symptoms &&
          other.menstralUpdate == this.menstralUpdate &&
          other.exerciseInfo == this.exerciseInfo &&
          other.emojiInfo == this.emojiInfo &&
          other.today == this.today &&
          other.mealModel == this.mealModel &&
          other.isSynced == this.isSynced);
}

class DailyLogDatabaseCompanion extends UpdateCompanion<DailyLogDatabaseData> {
  final Value<String> userId;
  final Value<String> dateKey;
  final Value<int?> waterGlass;
  final Value<int?> sleepTime;
  final Value<double?> weight;
  final Value<String?> symptoms;
  final Value<int?> menstralUpdate;
  final Value<String?> exerciseInfo;
  final Value<String?> emojiInfo;
  final Value<DateTime?> today;
  final Value<String?> mealModel;
  final Value<bool> isSynced;
  final Value<int> rowid;
  const DailyLogDatabaseCompanion({
    this.userId = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.waterGlass = const Value.absent(),
    this.sleepTime = const Value.absent(),
    this.weight = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.menstralUpdate = const Value.absent(),
    this.exerciseInfo = const Value.absent(),
    this.emojiInfo = const Value.absent(),
    this.today = const Value.absent(),
    this.mealModel = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyLogDatabaseCompanion.insert({
    required String userId,
    required String dateKey,
    this.waterGlass = const Value.absent(),
    this.sleepTime = const Value.absent(),
    this.weight = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.menstralUpdate = const Value.absent(),
    this.exerciseInfo = const Value.absent(),
    this.emojiInfo = const Value.absent(),
    this.today = const Value.absent(),
    this.mealModel = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       dateKey = Value(dateKey);
  static Insertable<DailyLogDatabaseData> custom({
    Expression<String>? userId,
    Expression<String>? dateKey,
    Expression<int>? waterGlass,
    Expression<int>? sleepTime,
    Expression<double>? weight,
    Expression<String>? symptoms,
    Expression<int>? menstralUpdate,
    Expression<String>? exerciseInfo,
    Expression<String>? emojiInfo,
    Expression<DateTime>? today,
    Expression<String>? mealModel,
    Expression<bool>? isSynced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (dateKey != null) 'date_key': dateKey,
      if (waterGlass != null) 'water_glass': waterGlass,
      if (sleepTime != null) 'sleep_time': sleepTime,
      if (weight != null) 'weight': weight,
      if (symptoms != null) 'symptoms': symptoms,
      if (menstralUpdate != null) 'menstral_update': menstralUpdate,
      if (exerciseInfo != null) 'exercise_info': exerciseInfo,
      if (emojiInfo != null) 'emoji_info': emojiInfo,
      if (today != null) 'today': today,
      if (mealModel != null) 'meal_model': mealModel,
      if (isSynced != null) 'is_synced': isSynced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyLogDatabaseCompanion copyWith({
    Value<String>? userId,
    Value<String>? dateKey,
    Value<int?>? waterGlass,
    Value<int?>? sleepTime,
    Value<double?>? weight,
    Value<String?>? symptoms,
    Value<int?>? menstralUpdate,
    Value<String?>? exerciseInfo,
    Value<String?>? emojiInfo,
    Value<DateTime?>? today,
    Value<String?>? mealModel,
    Value<bool>? isSynced,
    Value<int>? rowid,
  }) {
    return DailyLogDatabaseCompanion(
      userId: userId ?? this.userId,
      dateKey: dateKey ?? this.dateKey,
      waterGlass: waterGlass ?? this.waterGlass,
      sleepTime: sleepTime ?? this.sleepTime,
      weight: weight ?? this.weight,
      symptoms: symptoms ?? this.symptoms,
      menstralUpdate: menstralUpdate ?? this.menstralUpdate,
      exerciseInfo: exerciseInfo ?? this.exerciseInfo,
      emojiInfo: emojiInfo ?? this.emojiInfo,
      today: today ?? this.today,
      mealModel: mealModel ?? this.mealModel,
      isSynced: isSynced ?? this.isSynced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (waterGlass.present) {
      map['water_glass'] = Variable<int>(waterGlass.value);
    }
    if (sleepTime.present) {
      map['sleep_time'] = Variable<int>(sleepTime.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (symptoms.present) {
      map['symptoms'] = Variable<String>(symptoms.value);
    }
    if (menstralUpdate.present) {
      map['menstral_update'] = Variable<int>(menstralUpdate.value);
    }
    if (exerciseInfo.present) {
      map['exercise_info'] = Variable<String>(exerciseInfo.value);
    }
    if (emojiInfo.present) {
      map['emoji_info'] = Variable<String>(emojiInfo.value);
    }
    if (today.present) {
      map['today'] = Variable<DateTime>(today.value);
    }
    if (mealModel.present) {
      map['meal_model'] = Variable<String>(mealModel.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogDatabaseCompanion(')
          ..write('userId: $userId, ')
          ..write('dateKey: $dateKey, ')
          ..write('waterGlass: $waterGlass, ')
          ..write('sleepTime: $sleepTime, ')
          ..write('weight: $weight, ')
          ..write('symptoms: $symptoms, ')
          ..write('menstralUpdate: $menstralUpdate, ')
          ..write('exerciseInfo: $exerciseInfo, ')
          ..write('emojiInfo: $emojiInfo, ')
          ..write('today: $today, ')
          ..write('mealModel: $mealModel, ')
          ..write('isSynced: $isSynced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CycleEventTable extends CycleEvent
    with TableInfo<$CycleEventTable, CycleEventData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CycleEventTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    eventType,
    date,
    createdAt,
    updatedAt,
    userId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cycle_event';
  @override
  VerificationContext validateIntegrity(
    Insertable<CycleEventData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date, userId};
  @override
  CycleEventData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CycleEventData(
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
    );
  }

  @override
  $CycleEventTable createAlias(String alias) {
    return $CycleEventTable(attachedDatabase, alias);
  }
}

class CycleEventData extends DataClass implements Insertable<CycleEventData> {
  final String eventType;
  final String date;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? userId;
  const CycleEventData({
    required this.eventType,
    required this.date,
    required this.createdAt,
    this.updatedAt,
    this.userId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_type'] = Variable<String>(eventType);
    map['date'] = Variable<String>(date);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    return map;
  }

  CycleEventCompanion toCompanion(bool nullToAbsent) {
    return CycleEventCompanion(
      eventType: Value(eventType),
      date: Value(date),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
    );
  }

  factory CycleEventData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CycleEventData(
      eventType: serializer.fromJson<String>(json['eventType']),
      date: serializer.fromJson<String>(json['date']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      userId: serializer.fromJson<String?>(json['userId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventType': serializer.toJson<String>(eventType),
      'date': serializer.toJson<String>(date),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'userId': serializer.toJson<String?>(userId),
    };
  }

  CycleEventData copyWith({
    String? eventType,
    String? date,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<String?> userId = const Value.absent(),
  }) => CycleEventData(
    eventType: eventType ?? this.eventType,
    date: date ?? this.date,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    userId: userId.present ? userId.value : this.userId,
  );
  CycleEventData copyWithCompanion(CycleEventCompanion data) {
    return CycleEventData(
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      date: data.date.present ? data.date.value : this.date,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      userId: data.userId.present ? data.userId.value : this.userId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CycleEventData(')
          ..write('eventType: $eventType, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('userId: $userId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(eventType, date, createdAt, updatedAt, userId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CycleEventData &&
          other.eventType == this.eventType &&
          other.date == this.date &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.userId == this.userId);
}

class CycleEventCompanion extends UpdateCompanion<CycleEventData> {
  final Value<String> eventType;
  final Value<String> date;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<String?> userId;
  final Value<int> rowid;
  const CycleEventCompanion({
    this.eventType = const Value.absent(),
    this.date = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CycleEventCompanion.insert({
    required String eventType,
    required String date,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : eventType = Value(eventType),
       date = Value(date),
       createdAt = Value(createdAt);
  static Insertable<CycleEventData> custom({
    Expression<String>? eventType,
    Expression<String>? date,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? userId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventType != null) 'event_type': eventType,
      if (date != null) 'date': date,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (userId != null) 'user_id': userId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CycleEventCompanion copyWith({
    Value<String>? eventType,
    Value<String>? date,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<String?>? userId,
    Value<int>? rowid,
  }) {
    return CycleEventCompanion(
      eventType: eventType ?? this.eventType,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CycleEventCompanion(')
          ..write('eventType: $eventType, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('userId: $userId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DailyLogDatabaseTable dailyLogDatabase = $DailyLogDatabaseTable(
    this,
  );
  late final $CycleEventTable cycleEvent = $CycleEventTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    dailyLogDatabase,
    cycleEvent,
  ];
}

typedef $$DailyLogDatabaseTableCreateCompanionBuilder =
    DailyLogDatabaseCompanion Function({
      required String userId,
      required String dateKey,
      Value<int?> waterGlass,
      Value<int?> sleepTime,
      Value<double?> weight,
      Value<String?> symptoms,
      Value<int?> menstralUpdate,
      Value<String?> exerciseInfo,
      Value<String?> emojiInfo,
      Value<DateTime?> today,
      Value<String?> mealModel,
      Value<bool> isSynced,
      Value<int> rowid,
    });
typedef $$DailyLogDatabaseTableUpdateCompanionBuilder =
    DailyLogDatabaseCompanion Function({
      Value<String> userId,
      Value<String> dateKey,
      Value<int?> waterGlass,
      Value<int?> sleepTime,
      Value<double?> weight,
      Value<String?> symptoms,
      Value<int?> menstralUpdate,
      Value<String?> exerciseInfo,
      Value<String?> emojiInfo,
      Value<DateTime?> today,
      Value<String?> mealModel,
      Value<bool> isSynced,
      Value<int> rowid,
    });

class $$DailyLogDatabaseTableFilterComposer
    extends Composer<_$AppDatabase, $DailyLogDatabaseTable> {
  $$DailyLogDatabaseTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterGlass => $composableBuilder(
    column: $table.waterGlass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepTime => $composableBuilder(
    column: $table.sleepTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get menstralUpdate => $composableBuilder(
    column: $table.menstralUpdate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseInfo => $composableBuilder(
    column: $table.exerciseInfo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emojiInfo => $composableBuilder(
    column: $table.emojiInfo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get today => $composableBuilder(
    column: $table.today,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealModel => $composableBuilder(
    column: $table.mealModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyLogDatabaseTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyLogDatabaseTable> {
  $$DailyLogDatabaseTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterGlass => $composableBuilder(
    column: $table.waterGlass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepTime => $composableBuilder(
    column: $table.sleepTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get menstralUpdate => $composableBuilder(
    column: $table.menstralUpdate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseInfo => $composableBuilder(
    column: $table.exerciseInfo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emojiInfo => $composableBuilder(
    column: $table.emojiInfo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get today => $composableBuilder(
    column: $table.today,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealModel => $composableBuilder(
    column: $table.mealModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyLogDatabaseTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyLogDatabaseTable> {
  $$DailyLogDatabaseTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get waterGlass => $composableBuilder(
    column: $table.waterGlass,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepTime =>
      $composableBuilder(column: $table.sleepTime, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<String> get symptoms =>
      $composableBuilder(column: $table.symptoms, builder: (column) => column);

  GeneratedColumn<int> get menstralUpdate => $composableBuilder(
    column: $table.menstralUpdate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get exerciseInfo => $composableBuilder(
    column: $table.exerciseInfo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emojiInfo =>
      $composableBuilder(column: $table.emojiInfo, builder: (column) => column);

  GeneratedColumn<DateTime> get today =>
      $composableBuilder(column: $table.today, builder: (column) => column);

  GeneratedColumn<String> get mealModel =>
      $composableBuilder(column: $table.mealModel, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);
}

class $$DailyLogDatabaseTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyLogDatabaseTable,
          DailyLogDatabaseData,
          $$DailyLogDatabaseTableFilterComposer,
          $$DailyLogDatabaseTableOrderingComposer,
          $$DailyLogDatabaseTableAnnotationComposer,
          $$DailyLogDatabaseTableCreateCompanionBuilder,
          $$DailyLogDatabaseTableUpdateCompanionBuilder,
          (
            DailyLogDatabaseData,
            BaseReferences<
              _$AppDatabase,
              $DailyLogDatabaseTable,
              DailyLogDatabaseData
            >,
          ),
          DailyLogDatabaseData,
          PrefetchHooks Function()
        > {
  $$DailyLogDatabaseTableTableManager(
    _$AppDatabase db,
    $DailyLogDatabaseTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyLogDatabaseTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyLogDatabaseTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyLogDatabaseTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> dateKey = const Value.absent(),
                Value<int?> waterGlass = const Value.absent(),
                Value<int?> sleepTime = const Value.absent(),
                Value<double?> weight = const Value.absent(),
                Value<String?> symptoms = const Value.absent(),
                Value<int?> menstralUpdate = const Value.absent(),
                Value<String?> exerciseInfo = const Value.absent(),
                Value<String?> emojiInfo = const Value.absent(),
                Value<DateTime?> today = const Value.absent(),
                Value<String?> mealModel = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyLogDatabaseCompanion(
                userId: userId,
                dateKey: dateKey,
                waterGlass: waterGlass,
                sleepTime: sleepTime,
                weight: weight,
                symptoms: symptoms,
                menstralUpdate: menstralUpdate,
                exerciseInfo: exerciseInfo,
                emojiInfo: emojiInfo,
                today: today,
                mealModel: mealModel,
                isSynced: isSynced,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String dateKey,
                Value<int?> waterGlass = const Value.absent(),
                Value<int?> sleepTime = const Value.absent(),
                Value<double?> weight = const Value.absent(),
                Value<String?> symptoms = const Value.absent(),
                Value<int?> menstralUpdate = const Value.absent(),
                Value<String?> exerciseInfo = const Value.absent(),
                Value<String?> emojiInfo = const Value.absent(),
                Value<DateTime?> today = const Value.absent(),
                Value<String?> mealModel = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyLogDatabaseCompanion.insert(
                userId: userId,
                dateKey: dateKey,
                waterGlass: waterGlass,
                sleepTime: sleepTime,
                weight: weight,
                symptoms: symptoms,
                menstralUpdate: menstralUpdate,
                exerciseInfo: exerciseInfo,
                emojiInfo: emojiInfo,
                today: today,
                mealModel: mealModel,
                isSynced: isSynced,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyLogDatabaseTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyLogDatabaseTable,
      DailyLogDatabaseData,
      $$DailyLogDatabaseTableFilterComposer,
      $$DailyLogDatabaseTableOrderingComposer,
      $$DailyLogDatabaseTableAnnotationComposer,
      $$DailyLogDatabaseTableCreateCompanionBuilder,
      $$DailyLogDatabaseTableUpdateCompanionBuilder,
      (
        DailyLogDatabaseData,
        BaseReferences<
          _$AppDatabase,
          $DailyLogDatabaseTable,
          DailyLogDatabaseData
        >,
      ),
      DailyLogDatabaseData,
      PrefetchHooks Function()
    >;
typedef $$CycleEventTableCreateCompanionBuilder =
    CycleEventCompanion Function({
      required String eventType,
      required String date,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      Value<String?> userId,
      Value<int> rowid,
    });
typedef $$CycleEventTableUpdateCompanionBuilder =
    CycleEventCompanion Function({
      Value<String> eventType,
      Value<String> date,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<String?> userId,
      Value<int> rowid,
    });

class $$CycleEventTableFilterComposer
    extends Composer<_$AppDatabase, $CycleEventTable> {
  $$CycleEventTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CycleEventTableOrderingComposer
    extends Composer<_$AppDatabase, $CycleEventTable> {
  $$CycleEventTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CycleEventTableAnnotationComposer
    extends Composer<_$AppDatabase, $CycleEventTable> {
  $$CycleEventTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);
}

class $$CycleEventTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CycleEventTable,
          CycleEventData,
          $$CycleEventTableFilterComposer,
          $$CycleEventTableOrderingComposer,
          $$CycleEventTableAnnotationComposer,
          $$CycleEventTableCreateCompanionBuilder,
          $$CycleEventTableUpdateCompanionBuilder,
          (
            CycleEventData,
            BaseReferences<_$AppDatabase, $CycleEventTable, CycleEventData>,
          ),
          CycleEventData,
          PrefetchHooks Function()
        > {
  $$CycleEventTableTableManager(_$AppDatabase db, $CycleEventTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CycleEventTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CycleEventTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CycleEventTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> eventType = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CycleEventCompanion(
                eventType: eventType,
                date: date,
                createdAt: createdAt,
                updatedAt: updatedAt,
                userId: userId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventType,
                required String date,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CycleEventCompanion.insert(
                eventType: eventType,
                date: date,
                createdAt: createdAt,
                updatedAt: updatedAt,
                userId: userId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CycleEventTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CycleEventTable,
      CycleEventData,
      $$CycleEventTableFilterComposer,
      $$CycleEventTableOrderingComposer,
      $$CycleEventTableAnnotationComposer,
      $$CycleEventTableCreateCompanionBuilder,
      $$CycleEventTableUpdateCompanionBuilder,
      (
        CycleEventData,
        BaseReferences<_$AppDatabase, $CycleEventTable, CycleEventData>,
      ),
      CycleEventData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DailyLogDatabaseTableTableManager get dailyLogDatabase =>
      $$DailyLogDatabaseTableTableManager(_db, _db.dailyLogDatabase);
  $$CycleEventTableTableManager get cycleEvent =>
      $$CycleEventTableTableManager(_db, _db.cycleEvent);
}
