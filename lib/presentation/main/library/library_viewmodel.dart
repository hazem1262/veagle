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

  int matchesApiPage = 1;
  int sharedWithMeMatchesApiPage = 1;
  int myFriendsApiPage = 1;

  void getMyMatches({isReset = false}) {
    if(isReset) {
      matchesApiPage = 1;
    }
    state = state.copyWith(isLoading: true);
    safeResponse(
      unSafeCall: () => matchesRepository.getMyMatches(page: matchesApiPage),
      onSuccess: (apiResponse) {
        state = state.copyWith(isLoading: false, matches: apiResponse.data);
      },
      onFailed: (error) {
        state = state.copyWith(isLoading: false);
      }
    );
  }

  void getSharedWithMe({isReset = false}) {
    if(isReset) {
      sharedWithMeMatchesApiPage = 1;
    }
    state = state.copyWith(isLoading: true);
    safeResponse(
        unSafeCall: () => matchesRepository.getSharedWithMeMatches(page: sharedWithMeMatchesApiPage),
        onSuccess: (apiResponse) {
          state = state.copyWith(isLoading: false, sharedMatches: apiResponse.data);
        },
        onFailed: (error) {
          state = state.copyWith(isLoading: false);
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
    state = state.copyWith(isFriendsLoading: true);
    safeResponse(
        unSafeCall: () => friendsRepository.getFriendsList(page: myFriendsApiPage),
        onSuccess: (response) {
          state = state.copyWith(isFriendsLoading: false, myFriends: response.data);
        },
        onFailed: (e) {
          state = state.copyWith(isFriendsLoading: false);
        }
    );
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
}