import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/remote/friends/i_friends_repository.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/data/remote/matches/i_matches_repository.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/library/state/library_state.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

final AutoDisposeStateNotifierProvider<LibraryViewModel, LibraryState> libraryViewModelProvider = StateNotifierProvider.autoDispose<LibraryViewModel, LibraryState>((ref) {
  return LibraryViewModel(
    matchesRepository: getIt.get(),
    friendsRepository: getIt.get(),
  );
});

class LibraryViewModel extends StateNotifier<LibraryState> with ResponseHandler {
  LibraryViewModel({
    required this.matchesRepository,
    required this.friendsRepository,
  }) : super(const LibraryState());

  final IMatchesRepository matchesRepository;
  final IFriendsRepository friendsRepository;

  int myMatchesApiPage = 1;
  final myMatchesScrollController = ScrollController();

  int sharedWithMeMatchesApiPage = 1;
  final sharedWithMeScrollController = ScrollController();

  int myFriendsApiPage = 1;
  final myFriendsScrollController = ScrollController();


  void init() {
    state = state.copyWith(currentSegment: LocaleKeys.myMatches);
    getMyMatches();
    myMatchesScrollController.addListener(_onMyMatchesScroll);
    sharedWithMeScrollController.addListener(_onSharedWithMeMatchesScroll);
    myFriendsScrollController.addListener(_onMyFriendsScroll);
  }

  void getMyMatches({isReset = false}) {
    if(isReset) {
      myMatchesApiPage = 1;
    }
    state = state.copyWith(
      isMyMatchesLoading: myMatchesApiPage == 1,
      isMyMatchesLoadingMore: myMatchesApiPage != 1
    );
    safeResponse(
      unSafeCall: () => matchesRepository.getMyMatches(page: myMatchesApiPage),
      onSuccess: (apiResponse) {
        if(mounted) {
          state = state.copyWith(
              isMyMatchesLoading: false,
              isMyMatchesLoadingMore: false,
              isMyMatchesHasMore: (apiResponse.meta?.lastPage??0) > (apiResponse.meta?.currentPage??0),
              matches: myMatchesApiPage == 1 ? apiResponse.data : [...state.matches, ...apiResponse.data]
          );
        }
      },
      onFailed: (error) {
        if(mounted) {
          state = state.copyWith(isMyMatchesLoading: false, isMyMatchesLoadingMore: false);
        }
      }
    );
  }

  void getSharedWithMe({isReset = false}) {
    if(isReset) {
      sharedWithMeMatchesApiPage = 1;
    }
    state = state.copyWith(
      isSharedWithMeLoading: sharedWithMeMatchesApiPage == 1,
      isSharedWithMeLoadingMore: sharedWithMeMatchesApiPage != 1
    );
    safeResponse(
        unSafeCall: () => matchesRepository.getSharedWithMeMatches(page: sharedWithMeMatchesApiPage),
        onSuccess: (apiResponse) {
          state = state.copyWith(
            isSharedWithMeLoading: false,
            isSharedWithMeLoadingMore: false,
            sharedMatches: sharedWithMeMatchesApiPage == 1 ? apiResponse.data : [...state.sharedMatches, ...apiResponse.data],
            isSharedWithMeHasMore: (apiResponse.meta?.lastPage??0) > (apiResponse.meta?.currentPage??0),
          );
        },
        onFailed: (error) {
          state = state.copyWith(isSharedWithMeLoading: false, isMyFriendsLoadingMore: false);
        }
    );
  }

  void setCurrentSegment(String segment) {
    if(state.currentSegment == segment) return;
    state = state.copyWith(currentSegment: segment);
    if(segment == LocaleKeys.myMatches) {
      getMyMatches(isReset: true);
    } else {
      getSharedWithMe(isReset: true);
    }
  }

  void getMyFriends({isReset = false}) {
    if(isReset) {
      myFriendsApiPage = 1;
    }
    state = state.copyWith(
        isMyFriendsLoading: myFriendsApiPage == 1,
        isMyFriendsLoadingMore: myFriendsApiPage != 1
    );
    safeResponse(
        unSafeCall: () => friendsRepository.getFriendsList(page: myFriendsApiPage),
        onSuccess: (apiResponse) {
          state = state.copyWith(
            isMyFriendsLoading: false,
            isMyFriendsLoadingMore: false,
            myFriends:myFriendsApiPage == 1 ? apiResponse.data : [...state.myFriends, ...apiResponse.data],
            isMyFriendsHasMore: (apiResponse.meta?.lastPage??0) > (apiResponse.meta?.currentPage??0)
          );
        },
        onFailed: (e) {
          state = state.copyWith(isMyFriendsLoading: false, isMyFriendsLoadingMore: false);
        }
    );
  }

  void clearSelectedFriends() {
    state = state.copyWith(selectedMyFriends: []);
  }

  void selectUnSelectFriend({required Friend friend}) {
    List<Friend> tempList = [...state.selectedMyFriends];
    if(tempList.contains(friend)) {
      tempList.remove(friend);
    } else {
      tempList.add(friend);
    }
    state = state.copyWith(selectedMyFriends: tempList);
  }

  void shareVideoWithFriends({required int matchId, required BuildContext ctx}) {
    state = state.copyWith(isShareWithFriendsLoading: true);
    safeResponse(
      unSafeCall: () => matchesRepository.shareVideo(
        matchId: matchId,
        friendsIds: state.selectedMyFriends.map((friend) => friend.uuid!).toList()
      ),
      onSuccess: (apiResponse) {
        state = state.copyWith(isShareWithFriendsLoading: false);
        if(ctx.mounted) {
          appRouter.maybePop();
        }
      },
      onFailed: (error) {
        state = state.copyWith(isShareWithFriendsLoading: false);
      }
    );
  }

  void _onMyMatchesScroll() {
    if (!myMatchesScrollController.hasClients || state.isMyMatchesLoading || !state.isMyMatchesHasMore) return;

    const threshold = 200.0; // px from the bottom
    final position = myMatchesScrollController.position;
    final isNearBottom = position.maxScrollExtent - position.pixels <= threshold;

    if (isNearBottom) {
      myMatchesApiPage++;
      getMyMatches();
    }
  }

  void _onSharedWithMeMatchesScroll() {
    if (!sharedWithMeScrollController.hasClients || state.isSharedWithMeLoading || !state.isSharedWithMeHasMore) return;

    const threshold = 200.0; // px from the bottom
    final position = sharedWithMeScrollController.position;
    final isNearBottom = position.maxScrollExtent - position.pixels <= threshold;

    if (isNearBottom) {
      sharedWithMeMatchesApiPage++;
      getSharedWithMe();
    }
  }

  void _onMyFriendsScroll() {
    if (!myFriendsScrollController.hasClients || state.isMyFriendsLoading || !state.isMyFriendsHasMore) return;

    const threshold = 200.0; // px from the bottom
    final position = myFriendsScrollController.position;
    final isNearBottom = position.maxScrollExtent - position.pixels <= threshold;

    if (isNearBottom) {
      myFriendsApiPage++;
      getMyFriends();
    }
  }

  @override
  void dispose() {
    myMatchesScrollController.dispose();
    sharedWithMeScrollController.dispose();
    myFriendsScrollController.dispose();
    super.dispose();
  }
}