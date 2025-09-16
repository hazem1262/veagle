import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/data/remote/matches/models/match/match.dart';
import 'package:veagle/data/remote/matches/models/shared_match/shared_match.dart';
import 'package:veagle/generated/locale_keys.g.dart';
part 'library_state.freezed.dart';

@freezed
class LibraryState with _$LibraryState {
  const factory LibraryState({
    @Default(false) bool isMyMatchesLoading,
    @Default(false) bool isMyMatchesLoadingMore,
    @Default(false) bool isMyMatchesHasMore,

    @Default(false) bool isSharedWithMeLoading,
    @Default(false) bool isSharedWithMeLoadingMore,
    @Default(false) bool isSharedWithMeHasMore,

    @Default([]) List<Match> matches,
    @Default([]) List<SharedMatch> sharedMatches,
    @Default(LocaleKeys.myMatches) String currentSegment,

    @Default(false) bool isMyFriendsLoading,
    @Default(false) bool isMyFriendsLoadingMore,
    @Default(false) bool isMyFriendsHasMore,

    @Default([]) List<Friend> myFriends,
    @Default([]) List<Friend> selectedMyFriends,
    @Default(false) bool isShareWithFriendsLoading,
  }) = _LibraryState;
}
