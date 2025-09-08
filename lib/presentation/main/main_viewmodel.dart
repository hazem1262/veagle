import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/presentation/main/state/main_state.dart';


final AutoDisposeStateNotifierProvider<MainViewModel, MainState> mainViewModelProvider = StateNotifierProvider.autoDispose<MainViewModel, MainState>((ref) {
  return MainViewModel();
});

class MainViewModel extends StateNotifier<MainState> with ResponseHandler {
  MainViewModel() : super(const MainState());

  void onTabChanged(int index) {
    state = state.copyWith(currentIndex: index);
  }
}