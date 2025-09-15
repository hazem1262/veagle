import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/auth/splash/state/splash_state.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

final AutoDisposeStateNotifierProvider<SplashViewModel, SplashState> authViewModelProvider = StateNotifierProvider.autoDispose<SplashViewModel, SplashState>((ref) {
  return SplashViewModel(
    sharedPrefsManager: getIt.get(),
    authRepository: getIt.get()
  );
});

class SplashViewModel extends StateNotifier<SplashState> {
  SplashViewModel({
    required this.sharedPrefsManager,
    required this.authRepository,
  }) : super(const SplashState());

  final SharedPrefsManager sharedPrefsManager;
  final IAuthRepository authRepository;

  void init() async {
    authRepository.updateFCMToken();
    Future.delayed(const Duration(seconds: 2), () async {
      final token = await sharedPrefsManager.getToken();
      if(token != null && token.isNotEmpty) {
        appRouter.replace(const MainRoute());
      } else {
        appRouter.replace(const AuthRoute());
      }
    });
  }
}