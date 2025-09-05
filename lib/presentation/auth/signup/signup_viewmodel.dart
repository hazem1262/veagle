import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/presentation/auth/signup/state/signup_state.dart';


final AutoDisposeStateNotifierProvider<SignupViewModel, SignupState> signupViewModelProvider = StateNotifierProvider.autoDispose<SignupViewModel, SignupState>((ref) {
  return SignupViewModel();
});

class SignupViewModel extends StateNotifier<SignupState> {
  SignupViewModel() : super(const SignupState());
}