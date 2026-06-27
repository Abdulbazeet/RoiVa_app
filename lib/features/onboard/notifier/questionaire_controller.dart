import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/features/onboard/repository/questionaire_repo.dart';

class QuestionaireController extends AsyncNotifier<void> {
  late final QuestionaireRepository _repository;

  @override
  FutureOr<void> build() {
    _repository = ref.watch(questionaireRepositoryProvider);
  }

  Future<void> saveQuestionnaireData({required List<String> symptoms}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repository.saveQuestionnaireData(symptoms);
    });
  }
}

final questionaireControllerProvider =
    AsyncNotifierProvider<QuestionaireController, void>(
      QuestionaireController.new,
    );
