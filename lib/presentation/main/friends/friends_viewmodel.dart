import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/friends/i_friends_repository.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/friends/state/friends_state.dart';

final AutoDisposeStateNotifierProvider<FriendsViewModel, FriendsState> friendsViewModelProvider = StateNotifierProvider.autoDispose<FriendsViewModel, FriendsState>((ref) {
  return FriendsViewModel(
    friendsRepository: getIt.get()
  );
});

class FriendsViewModel extends StateNotifier<FriendsState> with ResponseHandler {
  FriendsViewModel({
    required this.friendsRepository
  }) : super(const FriendsState());
  final IFriendsRepository friendsRepository;

  int page = 1;

  void getFriendsList() async {
    state = state.copyWith(isLoading: true);
    safeResponse(
      unSafeCall: () => friendsRepository.getFriendsList(page: page),
      onSuccess: (response) {
        state = state.copyWith(isLoading: false, friends: response.data);
      },
      onFailed: (e) {
        state = state.copyWith(isLoading: false);
      }
    );
  }
}