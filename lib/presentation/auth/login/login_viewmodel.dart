import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/auth/models/auth_response/auth_response.dart';
import 'package:veagle/data/remote/auth/models/login_request/login_request.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/auth/login/state/login_state.dart';
import 'package:veagle/utils/chat/chat_sdk_contract.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

final AutoDisposeStateNotifierProvider<LoginViewModel, LoginState> loginViewModelProvider = StateNotifierProvider.autoDispose<LoginViewModel, LoginState>((ref) {
  return LoginViewModel(
    authRepository: getIt.get(),
    sharedPrefsManager: getIt.get(),
  );
});

class LoginViewModel extends StateNotifier<LoginState> with ResponseHandler {
  LoginViewModel({
    required this.authRepository,
    required this.sharedPrefsManager,
  }) : super(const LoginState());

  final IAuthRepository authRepository;
  final SharedPrefsManager sharedPrefsManager;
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
        if (apiResponse.data != null) {
          AuthResponse authResponse = apiResponse.data as AuthResponse;
          sharedPrefsManager.setToken(authResponse.token);
          sharedPrefsManager.setUserProfile(authResponse.user);
          appRouter.replaceAll([MainRoute()]);
        }
      },
      onFailed: (error) {
        state = state.copyWith(isLoading: false);
      }
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}