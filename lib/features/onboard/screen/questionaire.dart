import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_design/material_design.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/onboard/notifier/questionaire_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class QuestionaireScreen extends ConsumerStatefulWidget {
  const QuestionaireScreen({super.key});

  @override
  ConsumerState<QuestionaireScreen> createState() => _QuestionaireScreenState();
}

class _QuestionaireScreenState extends ConsumerState<QuestionaireScreen> {
  final List<String> selectedSymptoms = [];

  Future<void> _onSymptomSelected(String symptom) async {
    if (!selectedSymptoms.contains(symptom)) {
      setState(() {
        selectedSymptoms.add(symptom);
      });
    } else {
      setState(() {
        selectedSymptoms.remove(symptom);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final questionaire = ref.watch(questionaireControllerProvider.notifier);
    final questionaireState = ref.watch(questionaireControllerProvider);

    ref.listen(questionaireControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (_) {
          Utils.setSetupPage(1);
          context.go('/user-details');
        },
        error: (e, st) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saving questionnaire: $e')),
          );
        },
      );
    });
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30),
                    Center(
                      child: SmoothPageIndicator(
                        controller: PageController(initialPage: 0),
                        count: Utils.carouselmages.length,
                        effect: ExpandingDotsEffect(
                          activeDotColor: Theme.of(context).colorScheme.primary,
                          dotColor: Colors.grey.shade400,
                          dotHeight: 8,
                          dotWidth: 12,

                          expansionFactor: 3,
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                    Text(
                      'What Symptoms Are You Experiencing?',
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Select the symptoms you’re currently experiencing so we can personalize your support.',
                      textAlign: .center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    SizedBox(height: 20),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(Utils.symptoms.length, (index) {
                        final symptom = Utils.symptoms[index];
                        final isSelected = selectedSymptoms.contains(symptom);
                        return FilterChip(
                          label: Text(
                            symptom,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                          ),
                          selected: isSelected,
                          onSelected: (selected) => _onSymptomSelected(symptom),
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.1),
                          selectedColor: Theme.of(context).colorScheme.primary,

                          checkmarkColor: Theme.of(
                            context,
                          ).colorScheme.onSurface,
                        );
                      }),
                    ),
                    Spacer(),

                    ElevatedButton(
                      onPressed: () {
                        questionaire.saveQuestionnaireData(
                          symptoms: selectedSymptoms,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Next'),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            questionaireState.isLoading
                ? Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: .5),
                      ),
                      child: Center(
                        child: M3ELoadingIndicator(
                          containerColor: Colors.purple,
                        ),
                      ),
                    ),
                  )
                : Positioned.fill(child: SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
