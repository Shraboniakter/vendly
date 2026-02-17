import 'package:flutter_riverpod/legacy.dart';

final customerNavBarProvider =
StateNotifierProvider<customerNavBarViewModel, int>(
      (ref) => customerNavBarViewModel(),
);

class customerNavBarViewModel extends StateNotifier<int> {
  customerNavBarViewModel() : super(0);
  void onTabIndex(int index) {
    state = index;
  }
}
