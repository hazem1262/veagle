import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/profile/state/profile_state.dart';

final AutoDisposeStateNotifierProvider<ProfileViewModel, ProfileState> profileViewModelProvider = StateNotifierProvider.autoDispose<ProfileViewModel, ProfileState>((ref) {
  return ProfileViewModel(
    authRepository: getIt.get(),
  );
});

class ProfileViewModel extends StateNotifier<ProfileState> with ResponseHandler {
  ProfileViewModel({
    required this.authRepository,
  }) : super(const ProfileState());

  final IAuthRepository authRepository;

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

  }

  void deleteAccount() {

  }

}