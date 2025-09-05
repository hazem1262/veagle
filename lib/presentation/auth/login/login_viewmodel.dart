import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/presentation/auth/login/state/login_state.dart';


final AutoDisposeStateNotifierProvider<LoginViewModel, LoginState> loginViewModelProvider = StateNotifierProvider.autoDispose<LoginViewModel, LoginState>((ref) {
  return LoginViewModel();
});

class LoginViewModel extends StateNotifier<LoginState> {
  LoginViewModel() : super(const LoginState());
}