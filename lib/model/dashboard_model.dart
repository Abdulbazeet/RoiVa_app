import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class DashboardModel {
  DateTime? lastPeriod;
  int? waterIntake;
  int? sleepTime;
  int cycle;
  int currentDay;
  int? averageCycle;
  int? loggingStreak;
  DashboardModel({
    this.lastPeriod,
    this.waterIntake,
    this.sleepTime,
    required this.cycle,
    required this.currentDay,
    this.averageCycle,
    this.loggingStreak,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastPeriod': lastPeriod?.millisecondsSinceEpoch,
      'waterIntake': waterIntake,
      'sleepTime': sleepTime,
      'cycle': cycle,
      'currentDay': currentDay,
      'averageCycle': averageCycle,
      'loggingStreak': loggingStreak,
    };
  }

  factory DashboardModel.fromMap(Map<String, dynamic> map) {
    return DashboardModel(
      lastPeriod: map['lastPeriod'] != null ? DateTime.fromMillisecondsSinceEpoch(map['lastPeriod'] as int) : null,
      waterIntake: map['waterIntake'] != null ? map['waterIntake'] as int : null,
      sleepTime: map['sleepTime'] != null ? map['sleepTime'] as int : null,
      cycle: map['cycle'] as int,
      currentDay: map['currentDay'] as int,
      averageCycle: map['averageCycle'] != null ? map['averageCycle'] as int : null,
      loggingStreak: map['loggingStreak'] != null ? map['loggingStreak'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory DashboardModel.fromJson(String source) =>
      DashboardModel.fromMap(json.decode(source) as Map<String, dynamic>);

  DashboardModel copyWith({
    DateTime? lastPeriod,
    int? waterIntake,
    int? sleepTime,
    int? cycle,
    int? currentDay,
    int? averageCycle,
    int? loggingStreak,
  }) {
    return DashboardModel(
      lastPeriod: lastPeriod ?? this.lastPeriod,
      waterIntake: waterIntake ?? this.waterIntake,
      sleepTime: sleepTime ?? this.sleepTime,
      cycle: cycle ?? this.cycle,
      currentDay: currentDay ?? this.currentDay,
      averageCycle: averageCycle ?? this.averageCycle,
      loggingStreak: loggingStreak ?? this.loggingStreak,
    );
  }
}
