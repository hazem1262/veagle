import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/auth/models/login_request/login_request.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/auth/login/state/login_state.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';


final AutoDisposeStateNotifierProvider<LoginViewModel, LoginState> loginViewModelProvider = StateNotifierProvider.autoDispose<LoginViewModel, LoginState>((ref) {
  return LoginViewModel(
    authRepository: getIt.get()
  );
});

class LoginViewModel extends StateNotifier<LoginState> with ResponseHandler {
  LoginViewModel({
    required this.authRepository
  }) : super(const LoginState());
  final IAuthRepository authRepository;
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

  void login() {
    state = state.copyWith(isLoading: true);
    safeResponse(
        unSafeCall: () => authRepository.login(
            request: LoginRequest(
                phone: phoneController.text.addSaPhoneSuffix(),
                password: passwordController.text
            )
        ),
      onSuccess: (apiResponse) {
        state = state.copyWith(isLoading: false);
      },
      onFailed: (error) {
        state = state.copyWith(isLoading: false);
      }
    );
  }
}