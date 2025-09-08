import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/presentation/main/profile/state/profile_state.dart';

final AutoDisposeStateNotifierProvider<ProfileViewModel, ProfileState> profileViewModelProvider = StateNotifierProvider.autoDispose<ProfileViewModel, ProfileState>((ref) {
  return ProfileViewModel();
});

class ProfileViewModel extends StateNotifier<ProfileState> with ResponseHandler {
  ProfileViewModel() : super(const ProfileState());
}