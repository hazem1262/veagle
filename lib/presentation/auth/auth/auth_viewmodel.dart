import 'package:veagle/presentation/auth/auth/state/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final AutoDisposeStateNotifierProvider<AuthViewModel, AuthState> authViewModelProvider = StateNotifierProvider.autoDispose<AuthViewModel, AuthState>((ref) {
  return AuthViewModel();
});

class AuthViewModel extends StateNotifier<AuthState> {
  AuthViewModel() : super(const AuthState());

}