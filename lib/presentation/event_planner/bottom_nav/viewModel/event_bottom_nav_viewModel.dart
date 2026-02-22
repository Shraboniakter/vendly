import 'package:flutter_riverpod/legacy.dart';


final eventNavBarProvider =
StateNotifierProvider<eventNavBarViewModel, int>(
      (ref) => eventNavBarViewModel(),
);

class eventNavBarViewModel extends StateNotifier<int> {
  eventNavBarViewModel(): super(0);
  void onTabIndex(int index) {
    state = index;
  }
}
