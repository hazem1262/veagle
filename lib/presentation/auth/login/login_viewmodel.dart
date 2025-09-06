import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/presentation/auth/login/state/login_state.dart';


final AutoDisposeStateNotifierProvider<LoginViewModel, LoginState> loginViewModelProvider = StateNotifierProvider.autoDispose<LoginViewModel, LoginState>((ref) {
  return LoginViewModel();
});

class LoginViewModel extends StateNotifier<LoginState> {
  LoginViewModel() : super(const LoginState());

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  init() {
    phoneController.addListener((){
      state = state.copyWith();
    });

    passwordController.addListener((){
      state = state.copyWith();
    });
  }

  bool isValidInputs() {
    return phoneController.text.isNotEmpty && passwordController.text.isNotEmpty;
  }

  void togglePasswordVisibility() {
    state = state.copyWith(showPassword: !state.showPassword);
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}