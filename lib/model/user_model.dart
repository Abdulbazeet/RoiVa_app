// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UserModel {
  UserModel({
    this.uid,
    this.username,
    this.age,
    this.symptoms,
    this.periodData,
    this.dob,
    this.notificationSettings,
    this.weight,
  });

  final String? uid;
  final String? username;
  final int? age;
  final List<String>? symptoms;
  final PeriodData? periodData;
  final DateTime? dob;
  final NotificationSettings? notificationSettings;
  final double? weight;

  Map<String, dynamic> toMap({bool includeNulls = true}) {
    final map = <String, dynamic>{
      'weight': weight,
      'uid': uid,
      'username': username,
      'age': age,
      'symptoms': symptoms,
      'periodData': periodData?.toMap(),
      'dob': dob?.millisecondsSinceEpoch,
      'notificationSettings': notificationSettings?.toMap(),
    };

    if (includeNulls) {
      return map;
    }

    map.removeWhere((key, value) => value == null);
    return map;
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] as String? ?? '',
      weight: (map['weight'] as num?)?.toDouble(),
      username: map['username'] as String? ?? '',
      age: map['age'] != null ? map['age'] as int : null,
      symptoms: map['symptoms'] != null
          ? List<String>.from((map['symptoms']))
          : null,
      periodData: map['periodData'] != null
          ? PeriodData.fromMap(map['periodData'])
          : null,
      dob: map['dob'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['dob'], isUtc: true)
          : null,
      notificationSettings: map['notificationSettings'] != null
          ? NotificationSettings.fromMap(map['notificationSettings'])
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  /// Checks if the user has completed onboarding (has username, dob, and symptoms).
  bool get isOnboardingComplete {
    return (username?.isNotEmpty ?? false) &&
        dob != null &&
        periodData?.lastPeriodDate != null;
  }

  UserModel copyWith({
    String? uid,
    String? username,
    int? age,
    List<String>? symptoms,
    PeriodData? periodData,
    DateTime? dob,
    NotificationSettings? notificationSettings,
    double? weight,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      username: username ?? this.username,
      age: age ?? this.age,
      symptoms: symptoms ?? this.symptoms,
      periodData: periodData ?? this.periodData,
      dob: dob ?? this.dob,
      notificationSettings: notificationSettings ?? this.notificationSettings,
      weight: weight ?? this.weight,
    );
  }
}

class PeriodData {
  final DateTime? lastPeriodDate;
  PeriodData({this.lastPeriodDate});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastPeriodDate': lastPeriodDate?.millisecondsSinceEpoch,
    };
  }

  factory PeriodData.fromMap(Map<String, dynamic> map) {
    return PeriodData(
      lastPeriodDate: map['lastPeriodDate'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['lastPeriodDate'] as int)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PeriodData.fromJson(String source) =>
      PeriodData.fromMap(json.decode(source) as Map<String, dynamic>);

  PeriodData copyWith({DateTime? lastPeriodDate}) {
    return PeriodData(lastPeriodDate: lastPeriodDate ?? this.lastPeriodDate);
  }
}

class NotificationSettings {
  final bool hydrationReminder;
  final bool nutritionReminder;
  final bool movementReminder;
  final bool moodTrackingReminder;
  final SleepRoutine? sleepRoutine;

  NotificationSettings({
    required this.hydrationReminder,
    required this.nutritionReminder,
    required this.movementReminder,
    required this.moodTrackingReminder,
    this.sleepRoutine,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hydrationReminder': hydrationReminder,
      'nutritionReminder': nutritionReminder,
      'movementReminder': movementReminder,
      'moodTrackingReminder': moodTrackingReminder,
      'sleepRoutine': sleepRoutine?.toMap(),
    };
  }

  factory NotificationSettings.fromMap(Map<String, dynamic> map) {
    return NotificationSettings(
      hydrationReminder: map['hydrationReminder'] as bool,
      nutritionReminder: map['nutritionReminder'] as bool,
      movementReminder: map['movementReminder'] as bool,
      moodTrackingReminder: map['moodTrackingReminder'] as bool,
      sleepRoutine: map['sleepRoutine'] != null
          ? SleepRoutine.fromMap(map['sleepRoutine'])
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificationSettings.fromJson(String source) =>
      NotificationSettings.fromMap(json.decode(source) as Map<String, dynamic>);

  NotificationSettings copyWith({
    bool? hydrationReminder,
    bool? nutritionReminder,
    bool? movementReminder,
    bool? moodTrackingReminder,
    SleepRoutine? sleepRoutine,
  }) {
    return NotificationSettings(
      hydrationReminder: hydrationReminder ?? this.hydrationReminder,
      nutritionReminder: nutritionReminder ?? this.nutritionReminder,
      movementReminder: movementReminder ?? this.movementReminder,
      moodTrackingReminder: moodTrackingReminder ?? this.moodTrackingReminder,
      sleepRoutine: sleepRoutine ?? this.sleepRoutine,
    );
  }
}

class SleepRoutine {
  final DateTime wakeTime;
  final DateTime sleepTime;
  SleepRoutine({required this.wakeTime, required this.sleepTime});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wakeTime': wakeTime.millisecondsSinceEpoch,
      'sleepTime': sleepTime.millisecondsSinceEpoch,
    };
  }

  factory SleepRoutine.fromMap(Map<String, dynamic> map) {
    return SleepRoutine(
      wakeTime: DateTime.fromMillisecondsSinceEpoch(map['wakeTime'] as int),
      sleepTime: DateTime.fromMillisecondsSinceEpoch(map['sleepTime'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory SleepRoutine.fromJson(String source) =>
      SleepRoutine.fromMap(json.decode(source) as Map<String, dynamic>);
}

class Notification {
  bool affirmationEnabled;
  String affirmationTime;

  bool checkInEnabled;
  String checkInTime;

  bool exerciseEnabled;
  String exerciseTime;

  bool hydrationEnabled;
  String hydrationTime;

  bool sleepEnabled;
  String sleepTime;

  bool cycleEnabled;
  String cycleTime;
  Notification({
    required this.affirmationEnabled,
    required this.affirmationTime,
    required this.checkInEnabled,
    required this.checkInTime,
    required this.exerciseEnabled,
    required this.exerciseTime,
    required this.hydrationEnabled,
    required this.hydrationTime,
    required this.sleepEnabled,
    required this.sleepTime,
    required this.cycleEnabled,
    required this.cycleTime,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affirmationEnabled': affirmationEnabled,
      'affirmationTime': affirmationTime,
      'checkInEnabled': checkInEnabled,
      'checkInTime': checkInTime,
      'exerciseEnabled': exerciseEnabled,
      'exerciseTime': exerciseTime,
      'hydrationEnabled': hydrationEnabled,
      'hydrationTime': hydrationTime,
      'sleepEnabled': sleepEnabled,
      'sleepTime': sleepTime,
      'cycleEnabled': cycleEnabled,
      'cycleTime': cycleTime,
    };
  }

  factory Notification.fromMap(Map<String, dynamic> map) {
    return Notification(
      affirmationEnabled: map['affirmationEnabled'] as bool,
      affirmationTime: map['affirmationTime'] as String,
      checkInEnabled: map['checkInEnabled'] as bool,
      checkInTime: map['checkInTime'] as String,
      exerciseEnabled: map['exerciseEnabled'] as bool,
      exerciseTime: map['exerciseTime'] as String,
      hydrationEnabled: map['hydrationEnabled'] as bool,
      hydrationTime: map['hydrationTime'] as String,
      sleepEnabled: map['sleepEnabled'] as bool,
      sleepTime: map['sleepTime'] as String,
      cycleEnabled: map['cycleEnabled'] as bool,
      cycleTime: map['cycleTime'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Notification.fromJson(String source) =>
      Notification.fromMap(json.decode(source) as Map<String, dynamic>);

  Notification copyWith({
    bool? affirmationEnabled,
    String? affirmationTime,
    bool? checkInEnabled,
    String? checkInTime,
    bool? exerciseEnabled,
    String? exerciseTime,
    bool? hydrationEnabled,
    String? hydrationTime,
    bool? sleepEnabled,
    String? sleepTime,
    bool? cycleEnabled,
    String? cycleTime,
  }) {
    return Notification(
      affirmationEnabled: affirmationEnabled ?? this.affirmationEnabled,
      affirmationTime: affirmationTime ?? this.affirmationTime,
      checkInEnabled: checkInEnabled ?? this.checkInEnabled,
      checkInTime: checkInTime ?? this.checkInTime,
      exerciseEnabled: exerciseEnabled ?? this.exerciseEnabled,
      exerciseTime: exerciseTime ?? this.exerciseTime,
      hydrationEnabled: hydrationEnabled ?? this.hydrationEnabled,
      hydrationTime: hydrationTime ?? this.hydrationTime,
      sleepEnabled: sleepEnabled ?? this.sleepEnabled,
      sleepTime: sleepTime ?? this.sleepTime,
      cycleEnabled: cycleEnabled ?? this.cycleEnabled,
      cycleTime: cycleTime ?? this.cycleTime,
    );
  }
}
