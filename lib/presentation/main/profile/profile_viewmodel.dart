import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/profile/state/profile_state.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

final AutoDisposeStateNotifierProvider<ProfileViewModel, ProfileState> profileViewModelProvider = StateNotifierProvider.autoDispose<ProfileViewModel, ProfileState>((ref) {
  return ProfileViewModel(
    authRepository: getIt.get(),
    sharedPrefsManager: getIt.get(),
  );
});

class ProfileViewModel extends StateNotifier<ProfileState> with ResponseHandler {
  ProfileViewModel({
    required this.authRepository,
    required this.sharedPrefsManager
  }) : super(const ProfileState());

  final IAuthRepository authRepository;
  final SharedPrefsManager sharedPrefsManager;

  void getProfile() {
    state = state.copyWith(isLoading: true);
    safeResponse(
      unSafeCall: () => authRepository.getProfile(),
      onSuccess: (apiResponse) {
        state = state.copyWith(isLoading: false, user: apiResponse.data);
      },
      onFailed: (error) {
        state = state.copyWith(isLoading: false);
      }
    );
  }

  void logout() {
    sharedPrefsManager.clear();
    appRouter.replace(const AuthRoute());
  }

  void deleteAccount() {

  }
}