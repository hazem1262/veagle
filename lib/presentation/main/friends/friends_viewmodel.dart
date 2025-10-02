import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/friends/i_friends_repository.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/friends/state/friends_state.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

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
  final friendsScrollController = ScrollController();

  void init() {
    friendsScrollController.addListener(_onFriendsScroll);
    searchController.addListener(() {
      if(searchController.text.isEmpty) {
        state = state.copyWith(searchedFriend: null);
      } else {
        state = state.copyWith();
      }
    });
  }

  void getFriendsList({bool isReset = false}) async {
    if(isReset) {
      page = 1;
    }
    state = state.copyWith(
      isLoading: page == 1,
      isLoadingMore: page != 1
    );
    safeResponse(
      unSafeCall: () => friendsRepository.getFriendsList(page: page),
      onSuccess: (response) {
        state = state.copyWith(
            isLoading: false,
            isLoadingMore: false,
            hasMore: (response.meta?.lastPage??0) > (response.meta?.currentPage??0),
            friends: page == 1 ? response.data : [...state.friends, ...response.data]
        );
      },
      onFailed: (e) {
        state = state.copyWith(isLoading: false, isLoadingMore: false);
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
      },
      errorColor: Colors.orange
    );
  }

  void _onFriendsScroll() {
    if (!friendsScrollController.hasClients || state.isLoading || !state.hasMore) return;

    const threshold = 200.0; // px from the bottom
    final position = friendsScrollController.position;
    final isNearBottom = position.maxScrollExtent - position.pixels <= threshold;

    if (isNearBottom) {
      page++;
      getFriendsList();
    }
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

  void sendBlockFriendRequest(Friend friend) {
    state = state.copyWith(isBlockFriendLoading: true);
    safeResponse(
        unSafeCall: () => friendsRepository.blockFriend(userId: friend.uuid!),
        onSuccess: (response) {
          appRouter.maybePop();
          state = state.copyWith(isBlockFriendLoading: false);
          getFriendsList();
        },
        onFailed: (e) {
          state = state.copyWith(isSentRequestLoading: false);
        }
    );
  }

  @override
  void dispose() {
    friendsScrollController.dispose();
    searchController.dispose();
    super.dispose();
  }
}