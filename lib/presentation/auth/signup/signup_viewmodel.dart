import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/auth/models/auth_response/auth_response.dart';
import 'package:veagle/data/remote/auth/models/register_request/register_request.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/auth/auth/auth_screen.dart';
import 'package:veagle/presentation/auth/signup/state/signup_state.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';


final AutoDisposeStateNotifierProvider<SignupViewModel, SignupState> signupViewModelProvider = StateNotifierProvider.autoDispose<SignupViewModel, SignupState>((ref) {
  return SignupViewModel(
    authRepository: getIt.get(),
    sharedPrefsManager: getIt.get()
  );
});

class SignupViewModel extends StateNotifier<SignupState> with ResponseHandler {
  SignupViewModel({
    required this.authRepository,
    required this.sharedPrefsManager
  }) : super(const SignupState());

  final IAuthRepository authRepository;
  final SharedPrefsManager sharedPrefsManager;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  init() {
    phoneController.addListener((){
      state = state.copyWith();
    });

    passwordController.addListener((){
      state = state.copyWith();
    });

    confirmPasswordController.addListener((){
      state = state.copyWith();
    });

    nameController.addListener((){
      state = state.copyWith();
    });
  }

  bool isValidInputs() {
    return phoneController.text.isNotEmpty &&
           passwordController.text.isNotEmpty &&
           confirmPasswordController.text.isNotEmpty &&
           nameController.text.isNotEmpty &&
           emailController.text.isNotEmpty;
  }

  void togglePasswordVisibility() {
    state = state.copyWith(showPassword: !state.showPassword);
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(showConfirmPassword: !state.showConfirmPassword);
  }

  void signup() {
    state = state.copyWith(isLoading: true);
    safeResponse(
        unSafeCall: () => authRepository.register(
            request: RegisterRequest(
                name: nameController.text,
                phone: phoneController.text.addSaPhoneSuffix(),
                password: passwordController.text,
                email: emailController.text,
                passwordConfirmation: confirmPasswordController.text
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
    confirmPasswordController.dispose();
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }
}