import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/friends/i_friends_repository.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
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
  final TextEditingController searchController = TextEditingController();

  int page = 1;

  void init() {
    searchController.addListener(() {
      if(searchController.text.isEmpty) {
        state = state.copyWith(searchedFriend: null);
      }
    });
  }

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

  void searchFriends() async {
    state = state.copyWith(isSearchLoading: true, searchedFriend: null);
    safeResponse(
      unSafeCall: () => friendsRepository.searchFriends(searchQuery: searchController.text),
      onSuccess: (response) {
        state = state.copyWith(isSearchLoading: false, searchedFriend: response.data);
      },
      onFailed: (e) {
        state = state.copyWith(isSearchLoading: false);
      }
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void sendFriendRequest(Friend friend) {
    state = state.copyWith(isSentRequestLoading: true);
    safeResponse(
      unSafeCall: () => friendsRepository.sendFriendRequest(userId: friend.uuid!),
      onSuccess: (response) {
        state = state.copyWith(isSentRequestLoading: false);
        state = state.copyWith(searchedFriend: response.data);
      },
      onFailed: (e) {
        state = state.copyWith(isSentRequestLoading: false);
      }
    );
  }
}