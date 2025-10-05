import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/auth/models/update_profile_request/update_profile_request.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/profile/state/profile_state.dart';
import 'package:veagle/utils/chat/chat_sdk_contract.dart';
import 'package:veagle/utils/media/media_utils.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

final AutoDisposeStateNotifierProvider<ProfileViewModel, ProfileState> profileViewModelProvider = StateNotifierProvider.autoDispose<ProfileViewModel, ProfileState>((ref) {
  return ProfileViewModel(
    authRepository: getIt.get(),
    sharedPrefsManager: getIt.get(),
    chatSdkContract: getIt.get()
  );
});

class ProfileViewModel extends StateNotifier<ProfileState> with ResponseHandler {
  ProfileViewModel({
    required this.authRepository,
    required this.sharedPrefsManager,
    required this.chatSdkContract,
  }) : super(const ProfileState());

  final IAuthRepository authRepository;
  final SharedPrefsManager sharedPrefsManager;
  final ChatSdkContract chatSdkContract;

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

  void logout() async {
    await authRepository.logout();
    sharedPrefsManager.clear();
    chatSdkContract.logOut();
    appRouter.replace(const AuthRoute());
  }

  void deleteAccount() async {
    await authRepository.deleteAccount();
    sharedPrefsManager.clear();
    chatSdkContract.logOut();
    appRouter.replace(const AuthRoute());
  }

  void updateUserProfile({required ImageSource source}) async {
    final image = await pickImage(source: source);
    if(image != null) {
      state = state.copyWith(isUpdateProfileLoading: true);
      safeResponse(
          unSafeCall: () => authRepository.updateProfile(
            request: UpdateProfileRequest(
              profileImagePath: image.path
            )
          ),
          onSuccess: (apiResponse) {
            state = state.copyWith(isUpdateProfileLoading: false, user: apiResponse.data);
            sharedPrefsManager.setUserProfile(apiResponse.data);
          },
          onFailed: (error) {
            state = state.copyWith(isUpdateProfileLoading: false);
          }
      );
    }
  }

  void updateLanguage({required String language}) async {
    authRepository.updateDeviceLanguage(lang: language);
  }

  void removeProfilePhoto() {
    state = state.copyWith(isUpdateProfileLoading: true);
    safeResponse(
        unSafeCall: () => authRepository.deleteProfilePicture(),
        onSuccess: (apiResponse) {
          state = state.copyWith(isUpdateProfileLoading: false, user: state.user?.copyWith(photo: null));
        },
        onFailed: (error) {
          state = state.copyWith(isUpdateProfileLoading: false);
        }
    );
  }
}