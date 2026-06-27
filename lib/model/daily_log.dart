import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class DailyLog {
  final int? waterGlass;
  final int? sleepTime;
  final double? weight;
  final List<String>? symptoms;
  final int? menstralUpdate;
  final ExerciseInfo? exerciseInfo;
  final List<EmojiInfo>? emojiInfo;
  final DateTime? today;
  final DateTime? lastPeriod;
  final MealModel? mealModel;

  DailyLog({
    this.waterGlass,
    this.sleepTime,
    this.weight,
    this.symptoms,
    this.menstralUpdate,
    this.exerciseInfo,
    this.emojiInfo,
    this.today,
    this.lastPeriod,
    this.mealModel,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'waterGlass': waterGlass,
      'sleepTime': sleepTime,
      'weight': weight,
      'symptoms': symptoms,
      'menstralUpdate': menstralUpdate,
      'exerciseInfo': exerciseInfo?.toMap(),
      'emojiInfo': emojiInfo?.map((x) => x.toMap()).toList(),
      'today': today?.millisecondsSinceEpoch,
      'lastPeriod': lastPeriod?.millisecondsSinceEpoch,
      'mealModel': mealModel?.toMap(),
    };
  }

  factory DailyLog.fromMap(Map<String, dynamic> map) {
    return DailyLog(
      waterGlass: map['waterGlass'] != null ? map['waterGlass'] as int : null,
      sleepTime: map['sleepTime'] != null ? map['sleepTime'] as int : null,
      weight: map['weight'] != null ? map['weight'] as double : null,
      symptoms: map['symptoms'] != null
          ? List<String>.from((map['symptoms'] as List<String>))
          : null,
      menstralUpdate: map['menstralUpdate'] != null
          ? map['menstralUpdate'] as int
          : null,
      exerciseInfo: map['exerciseInfo'] != null
          ? ExerciseInfo.fromMap(map['exerciseInfo'] as Map<String, dynamic>)
          : null,
      emojiInfo: map['emojiInfo'] != null
          ? List<EmojiInfo>.from(
              (map['emojiInfo'] as List<int>).map<EmojiInfo?>(
                (x) => EmojiInfo.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      today: map['today'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['today'] as int)
          : null,
      lastPeriod: map['lastPeriod'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['lastPeriod'] as int)
          : null,
      mealModel: map['mealModel'] != null
          ? MealModel.fromMap(map['mealModel'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory DailyLog.fromJson(String source) =>
      DailyLog.fromMap(json.decode(source) as Map<String, dynamic>);

  DailyLog copyWith({
    int? waterGlass,
    int? sleepTime,
    double? weight,
    List<String>? symptoms,
    int? menstralUpdate,
    ExerciseInfo? exerciseInfo,
    List<EmojiInfo>? emojiInfo,
    DateTime? today,
    DateTime? lastPeriod,
    MealModel? mealModel,
  }) {
    return DailyLog(
      waterGlass: waterGlass ?? this.waterGlass,
      sleepTime: sleepTime ?? this.sleepTime,
      weight: weight ?? this.weight,
      symptoms: symptoms ?? this.symptoms,
      menstralUpdate: menstralUpdate ?? this.menstralUpdate,
      exerciseInfo: exerciseInfo ?? this.exerciseInfo,
      emojiInfo: emojiInfo ?? this.emojiInfo,
      today: today ?? this.today,
      lastPeriod: lastPeriod ?? this.lastPeriod,
      mealModel: mealModel ?? this.mealModel,
    );
  }
}

class ExerciseInfo {
  List<String>? exercise;
  String? duration;
  ExerciseInfo({this.exercise, this.duration});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exercise': exercise, 'duration': duration};
  }

  factory ExerciseInfo.fromMap(Map<String, dynamic> map) {
    return ExerciseInfo(
      exercise: map['exercise'] != null
          ? List<String>.from((map['exercise']))
          : null,
      duration: map['duration'] != null ? map['duration'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ExerciseInfo.fromJson(String source) =>
      ExerciseInfo.fromMap(json.decode(source) as Map<String, dynamic>);

  ExerciseInfo copyWith({List<String>? exercise, String? duration}) {
    return ExerciseInfo(
      exercise: exercise ?? this.exercise,
      duration: duration ?? this.duration,
    );
  }
}

class EmojiInfo {
  final String? emoji;
  final String? Label;
  final String? note;
  final DateTime? timestamp;
  EmojiInfo({this.emoji, this.Label, this.note, this.timestamp});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emoji': emoji,
      'Label': Label,
      'note': note,
      'timestamp': timestamp?.millisecondsSinceEpoch,
    };
  }

  factory EmojiInfo.fromMap(Map<String, dynamic> map) {
    return EmojiInfo(
      emoji: map['emoji'] != null ? map['emoji'] as String : null,
      Label: map['Label'] != null ? map['Label'] as String : null,
      note: map['note'] != null ? map['note'] as String : null,
      timestamp: map['timestamp'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['timestamp'] as int)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory EmojiInfo.fromJson(String source) =>
      EmojiInfo.fromMap(json.decode(source) as Map<String, dynamic>);

  EmojiInfo copyWith({
    String? emoji,
    String? Label,
    String? note,
    DateTime? timestamp,
  }) {
    return EmojiInfo(
      emoji: emoji ?? this.emoji,
      Label: Label ?? this.Label,
      note: note ?? this.note,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

class MealModel {
  final int? mealPlanIndex;
  final Map<String, List<List<String>>>? selectedPlan;
  final List<int?>? slotSelection;
  MealModel({this.mealPlanIndex, this.selectedPlan, this.slotSelection});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mealPlanIndex': mealPlanIndex,
      'selectedPlan': selectedPlan,
      'slotSelection': slotSelection,
    };
  }

  factory MealModel.fromMap(Map<String, dynamic> map) {
    final selectedPlan = map['selectedPlan'];
    final slotSelection = map['slotSelection'];

    return MealModel(
      mealPlanIndex: map['mealPlanIndex'] != null
          ? map['mealPlanIndex'] as int
          : null,

      selectedPlan: selectedPlan is Map
          ? selectedPlan.map<String, List<List<String>>>(
              (key, value) => MapEntry(
                key.toString(),
                (value as List)
                    .map<List<String>>((e) => List<String>.from(e as List))
                    .toList(),
              ),
            )
          : null,

      slotSelection: slotSelection != null
          ? List<int?>.from(slotSelection as List)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory MealModel.fromJson(String source) =>
      MealModel.fromMap(json.decode(source) as Map<String, dynamic>);

  MealModel copyWith({
    int? mealPlanIndex,
   Map<String, List<List<String>>>? selectedPlan,
    List<int?>? slotSelection,
  }) {
  return MealModel(
      mealPlanIndex: mealPlanIndex ?? this.mealPlanIndex,
      selectedPlan: selectedPlan ?? this.selectedPlan,
      slotSelection: slotSelection ?? this.slotSelection,
    );
  }
}
