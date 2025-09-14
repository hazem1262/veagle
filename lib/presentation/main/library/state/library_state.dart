import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/data/remote/matches/models/match/match.dart';
import 'package:veagle/data/remote/matches/models/shared_match/shared_match.dart';
import 'package:veagle/generated/locale_keys.g.dart';
part 'library_state.freezed.dart';

@freezed
class LibraryState with _$LibraryState {
  const factory LibraryState({
    @Default(false) bool isLoading,
    @Default([]) List<Match> matches,
    @Default([]) List<SharedMatch> sharedMatches,
    @Default(LocaleKeys.myMatches) String currentSegment,
    @Default(false) bool isFriendsLoading,
    @Default([]) List<Friend> myFriends,
    @Default([]) List<Friend> selectedMyFriends,
    @Default(false) bool isShareWithFriendsLoading,
  }) = _LibraryState;
}
