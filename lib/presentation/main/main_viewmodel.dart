import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/state/main_state.dart';


final AutoDisposeStateNotifierProvider<MainViewModel, MainState> mainViewModelProvider = StateNotifierProvider.autoDispose<MainViewModel, MainState>((ref) {
  return MainViewModel(authRepository: getIt.get());
});

class MainViewModel extends StateNotifier<MainState> with ResponseHandler {
  MainViewModel({required this.authRepository}) : super(const MainState());
  final IAuthRepository authRepository;
  final pagerController = PageController();

  init() {
    authRepository.updateFCMToken();
  }

  void onTabChanged(int index) {
    state = state.copyWith(currentIndex: index);
    pagerController.jumpToPage(index);
  }
}