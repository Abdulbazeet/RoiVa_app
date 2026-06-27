import 'package:flutter_riverpod/legacy.dart';

class SelectedIndexNotifier extends StateNotifier<int> {
  SelectedIndexNotifier() : super(0);

  void selectTab(int index) {
    state = index;
  }
}

final selectedIndexProvider = StateNotifierProvider<SelectedIndexNotifier, int>(
  (ref) {
    return SelectedIndexNotifier();
  },
);
