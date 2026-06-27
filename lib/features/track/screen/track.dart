import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:intl/intl.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/onboard/notifier/auth_controller.dart';
import 'package:oviora/features/track/notifier/track_notifier.dart';
import 'package:oviora/features/track/widget/exercise_track.dart';
import 'package:oviora/features/track/widget/health_track.dart';
import 'package:oviora/features/track/widget/meal_track.dart';
import 'package:oviora/features/track/widget/menstral_update.dart';
import 'package:oviora/features/track/widget/mood_track.dart';
import 'package:oviora/features/track/widget/sleep_track.dart';
import 'package:oviora/features/track/widget/symptoms_track.dart';
import 'package:oviora/model/daily_log.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Track extends ConsumerStatefulWidget {
  const Track({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TrackState();
}

class _TrackState extends ConsumerState<Track> with WidgetsBindingObserver {
  int glassOfWater = 0;
  double weightDifference = 0.0;
  double weight = 0.0;
  double previousWeight = 0.0;
  List<String> sleep = ['3h', '4h', '5h', '6h', '7h', '8h', '9h+'];
  int? sleepIndex;
  List<String> selectedSymptoms = [];
  late final mergedSymptoms = {...Utils.symptoms, ...selectedSymptoms}.toList();
  final List<String> selectedExercises = [];
  int? emojiIndex;
  int? cyclePhaseIndex;

  int selectedTime = 2;
  String? lastPeriod;

  final TextEditingController customSymptomsController =
      TextEditingController();
  final TextEditingController moodNoteController = TextEditingController();

  Timer? _autoSaveTimer;
  List<EmojiInfo> emojiInfoList = [];

  // Meal tracking state
  Map<String, List<List<String>>> mealPlan = {};
  int? mealPlanIndex;
  String? _mealPlanDateKey;
  List<int?> mealSlotSelection =
      []; // null = none selected, 0/1/2 = chosen option

  //
  bool _isLoadingLog = false;
  bool _hasChanges = false;
  bool _isSavingLog = false;

  String? _previousWeightPrefsKey(String? userId) {
    if (userId == null || userId.isEmpty) {
      return null;
    }
    return 'previous_weight_$userId';
  }

  Future<double?> _getPersistedPreviousWeight(String? userId) async {
    final key = _previousWeightPrefsKey(userId);
    if (key == null) {
      return null;
    }
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(key);
  }

  Future<void> _persistPreviousWeight(double value) async {
    final userId = ref.read(authStateProvider).value?.uid;
    final key = _previousWeightPrefsKey(userId);
    if (key == null || value <= 0) {
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(key, value);
  }

  void _initializeMealPlan() {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    if (_mealPlanDateKey != today) {
      setState(() {
        final rng = Random();
        int randomIndex = rng.nextInt(Utils.mealPlans.length);
        mealPlan = Utils.mealPlans[randomIndex];
        mealPlanIndex = randomIndex;
        mealSlotSelection = List.filled(mealPlan.length, null);
        _mealPlanDateKey = today;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    customSymptomsController.addListener(_autosaveLogOffline);
    moodNoteController.addListener(_autosaveLogOffline);
    // _initializeMealPlan();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _loadLog();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      // unawaited(_flushAutoSave(force: true));
      unawaited(_saveLogOfflineWhenOff());
    }
  }

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    // _scheduleAutoSave();
    _autosaveLogOffline();
  }

  //build log from current state
  DailyLog _buildDailyLog() {
    return DailyLog(
      menstralUpdate: cyclePhaseIndex,
      today: DateTime.now(),
      sleepTime: sleepIndex,
      symptoms: selectedSymptoms,
      waterGlass: glassOfWater,
      weight: weight > 0 ? weight : null,
      emojiInfo: emojiInfoList,
      exerciseInfo: ExerciseInfo(
        exercise: selectedExercises.isEmpty ? null : selectedExercises,
        duration: selectedExercises.isEmpty
            ? null
            : Utils.exerciseTimes[selectedTime],
      ),
     mealModel: MealModel(
        mealPlanIndex: mealPlanIndex,
        selectedPlan: mealPlan,
        slotSelection: mealSlotSelection,
      ),
    );
  }

  //load the log for today and populate the state

  Future<void> _loadLog() async {
    _isLoadingLog = true;
    try {
      final notifier = ref.read(trackNotifier.notifier);
      final log = await notifier.getLog();
      final periodDate = await notifier.getLastPeriod();

      if (!mounted) return;
      setState(() {
        lastPeriod = _formatLastPeriod(periodDate);
      });

      log.when(
        data: (data) async {
          final profile = await ref.read(profileProvider.future);
          final userId = ref.read(authStateProvider).value?.uid;
          final profileWeight = profile?.weight;
          final persistedPreviousWeight = await _getPersistedPreviousWeight(
            userId,
          );

          final todayWeight = data?.weight;
          final resolvedWeight = todayWeight != null && todayWeight > 0
              ? todayWeight
              : profileWeight ?? 0.0;
          final resolvedPreviousWeight =
              persistedPreviousWeight ?? profileWeight ?? 0.0;
          final resolvedWeightDifference = resolvedWeight > 0
              ? resolvedWeight - resolvedPreviousWeight
              : 0.0;

          if (data != null) {
            setState(() {
              glassOfWater = data.waterGlass ?? 0;
              cyclePhaseIndex = data.menstralUpdate;
              sleepIndex = data.sleepTime;
              weight = resolvedWeight;
              previousWeight = resolvedPreviousWeight;
              weightDifference = resolvedWeightDifference;
              selectedSymptoms.addAll(data.symptoms ?? []);
              //emojiIndex = data.emojiInfo?.emojisIndex!.first ?? 0;
              selectedExercises.addAll(data.exerciseInfo?.exercise ?? []);
              selectedTime = Utils.exerciseTimes.indexOf(
                data.exerciseInfo?.duration ?? Utils.exerciseTimes.first,
              );
              emojiInfoList = data.emojiInfo ?? [];

              // print(Utils.symptoms);
              // print(selectedSymptoms);
            });
            // Restore meal data if it exists, otherwise generate new plan
          if (data.mealModel?.selectedPlan != null) {
              setState(() {
                mealPlanIndex = data.mealModel!.mealPlanIndex;
                mealPlan = data.mealModel!.selectedPlan!;

                mealSlotSelection = List<int?>.from(
                  data.mealModel!.slotSelection ??
                      List<int?>.filled(mealPlan.length, null),
                );

                _mealPlanDateKey = DateFormat(
                  'yyyy-MM-dd',
                ).format(DateTime.now());
              });
            } else {
              _initializeMealPlan();
            }
          } else {
            setState(() {
              weight = resolvedWeight;
              previousWeight = resolvedPreviousWeight;
              weightDifference = resolvedWeightDifference;
            });

            _initializeMealPlan();
          }
        },
        error: (error, stackTrace) {
          // print('[Track] _loadLog: failed -> $error');
          // print(stackTrace);
        },
        loading: () {},
      );
    } finally {
      _isLoadingLog = false;
    }
  }

  String _formatLastPeriod(DateTime? periodDate) {
    if (periodDate == null) {
      return '-';
    }
    if (DateUtils.isSameDay(periodDate, DateTime.now())) {
      return 'Today';
    }
    if (DateUtils.isSameDay(
      periodDate,
      DateTime.now().subtract(Duration(days: 1)),
    )) {
      return 'Yesterday';
    }
    return DateFormat('d MMMM, yyyy').format(periodDate);
  }

  Future<void> _refreshLastPeriod() async {
    final periodDate = await ref.read(trackNotifier.notifier).getLastPeriod();
    if (!mounted) return;

    super.setState(() {
      lastPeriod = _formatLastPeriod(periodDate);
    });
  }

  //save log to local database without affecting the UI state (used for auto-saving)
  Future<void> _saveLogOfflineWhenOff() async {
    if (!_hasChanges || _isSavingLog) return;

    final log = _buildDailyLog();
    _isSavingLog = true;
    _hasChanges = false;
    try {
      await ref.read(trackNotifier.notifier).saveLog(log);
      await _refreshLastPeriod();
      unawaited(_saveOnline(log));
    } catch (e) {
      _hasChanges = true;
    } finally {
      _isSavingLog = false;
    }
  }

  void _autosaveLogOffline() {
    if (_isLoadingLog) return;
    _hasChanges = true;
    _autoSaveTimer?.cancel();
    // print(Utils.symptoms);
    // print(selectedSymptoms);

    _autoSaveTimer = Timer(const Duration(milliseconds: 700), () {
      // print('[Track] _autosaveLogOffline: timer fired');
      unawaited(_saveLogOfflineWhenOff());
    });
  }

  Future<void> _saveOnline(DailyLog log) async {
    try {
      await ref.read(trackNotifier.notifier).saveTodayLog(log);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void deactivate() {
    _autoSaveTimer?.cancel();
    unawaited(_saveLogOfflineWhenOff());
    super.deactivate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    customSymptomsController.removeListener(_autosaveLogOffline);
    moodNoteController.removeListener(_autosaveLogOffline);
    _autoSaveTimer?.cancel();
    // unawaited(_flushAutoSave(force: true));
    customSymptomsController.dispose();
    moodNoteController.dispose();
    super.dispose();
  }

  Future<void> _onExerciseSelected(String exercise) async {
    if (!selectedExercises.contains(exercise)) {
      setState(() {
        selectedExercises.add(exercise);
      });
    } else {
      setState(() {
        selectedExercises.remove(exercise);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasSelectedExercises = selectedExercises.isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ).copyWith(bottom: 0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Track Today',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Text(
                  DateFormat('EEEE, MMM d').format(DateTime.now()),
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 20),

                // for water and weight tracking
                healthTrack(
                  context: context,
                  reduce: glassOfWater > 0
                      ? () {
                          setState(() {
                            if (glassOfWater > 0) {
                              glassOfWater--;
                            }
                          });
                        }
                      : null,

                  increase: glassOfWater < 8
                      ? () {
                          setState(() {
                            if (glassOfWater < 8) {
                              glassOfWater++;
                            }
                          });
                        }
                      : null,
                  glassOfWater: glassOfWater,
                  weight: weight,
                  previousWeight: previousWeight,
                  weightDifference: weightDifference,
                  showModal: () {
                    showDialog(
                      context: context,
                      // barrierColor: Theme.of(
                      //   context,
                      // ).colorScheme.surface.withValues(blue: .25),
                      builder: (context) {
                        final TextEditingController weightController =
                            TextEditingController(
                              text: weight > 0 ? weight.toString() : '',
                            );
                        return AlertDialog(
                          title: Text(
                            'Update Weight',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
                          ),
                          content: TextField(
                            controller: weightController,
                            keyboardType: TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Weight (kg)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                final newWeight = double.tryParse(
                                  weightController.text.trim(),
                                );
                                if (newWeight == null || newWeight <= 0) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Enter a valid weight greater than 0.',
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                final replacedWeight = weight;
                                await ref
                                    .read(trackNotifier.notifier)
                                    .changeWeight(newWeight);

                                if (!context.mounted) {
                                  return;
                                }

                                final updateFailed = ref
                                    .read(trackNotifier)
                                    .hasError;

                                if (updateFailed) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Could not update weight. Please try again.',
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                super.setState(() {
                                  previousWeight = replacedWeight;
                                  weightDifference = newWeight - replacedWeight;
                                  weight = newWeight;
                                });
                                await _persistPreviousWeight(replacedWeight);

                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                }
                              },
                              child: Text('Save'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
                SizedBox(height: 20),

                /// Sleep Quality Tracking
                sleepTrack(
                  context: context,
                  onSelected: (int? index) {
                    setState(() {
                      sleepIndex = index;
                    });
                  },

                  sleepIndex: sleepIndex,
                  sleep: sleep,
                  onSleepSelected: (int? index) {
                    if (index! < 5) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Less than 8 hours? Your body needs atleast 8 hours of sleep',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          duration: Duration(seconds: 2),

                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.surface,
                        ),
                        snackBarAnimationStyle: AnimationStyle(
                          curve: Curves.bounceInOut,
                          reverseCurve: Curves.bounceInOut,
                          duration: Duration(seconds: 1),
                        ),
                      );
                    }
                  },
                ),

                SizedBox(height: 20),

                /// Exercise Tracking
                exerciseTrack(
                  context: context,
                  selectedExercises: selectedExercises,
                  onExerciseSelected: (exercise) =>
                      _onExerciseSelected(exercise),
                  onSelected: (index) {
                    setState(() {
                      selectedTime = index;
                    });
                  },
                  hasSelectedExercises: hasSelectedExercises,
                  selectedTime: selectedTime,
                ),

                SizedBox(height: 20),

                // meal tracking
                mealTrack(
                  context: context,
                  plan: mealPlan,
                  slotSelection: mealSlotSelection,
                  onOptionSelected: (slotIndex, optionIndex) {
                    setState(() {
                      mealSlotSelection[slotIndex] = optionIndex;
                    });
                  },
                ),

                //
                SizedBox(height: 20),

                /// Symptom Tracking
                symptomTrack(
                  context: context,
                  selectedSymptoms: selectedSymptoms,
                  customSymptomsController: customSymptomsController,
                  mergedSymptoms: mergedSymptoms,
                  setState: setState,
                ),

                SizedBox(height: 20),

                /// Emotion Tracking
                moodTrack(
                  context: context,
                  emojiInfoList: emojiInfoList,
                  emojiIndex: emojiIndex,
                  moodNoteController: moodNoteController,
                  onLogMood: () {
                    setState(() {});
                  },
                ),

                SizedBox(height: 20),

                //menstarl update tracking
                menstralUpdate(
                  context: context,
                  lastPeriod: lastPeriod,
                  cyclePhaseIndex: cyclePhaseIndex,
                  onClicked: (int? index) {
                    setState(() {
                      cyclePhaseIndex = index;
                    });
                  },
                ),

                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
