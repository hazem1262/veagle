import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/auth/forgot_password/state/forgot_password_state.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/utils.dart';

final AutoDisposeStateNotifierProvider<ForgotPasswordViewModel, ForgotPasswordState> forgotPasswordViewModelProvider = StateNotifierProvider.autoDispose<ForgotPasswordViewModel, ForgotPasswordState>((ref) {
  return ForgotPasswordViewModel(
      authRepository: getIt.get(),
  );
});

class ForgotPasswordViewModel extends StateNotifier<ForgotPasswordState> with ResponseHandler {
  ForgotPasswordViewModel({
    required this.authRepository,
  }) : super(const ForgotPasswordState());

  final IAuthRepository authRepository;
  final TextEditingController emailController = TextEditingController();

  init() {
    emailController.addListener((){
      state = state.copyWith();
    });
  }

  bool isValidInputs() {
    return emailController.text.isNotEmpty;
  }

  void forgotPassword() {
    state = state.copyWith(isLoading: true);
    safeResponse(
      unSafeCall: () => authRepository.forgotPassword(email: emailController.text.trim()),
      onSuccess: (response) {
        state = state.copyWith(isLoading: false,);
        if(response.message?.isNotEmpty == true) {
          showSuccessMsg(message: response.message??'');
        }
        appRouter.maybePop();
      },
      onFailed: (error) {
        state = state.copyWith(isLoading: false);
      }
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }


}