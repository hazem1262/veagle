import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';

part 'friends_state.freezed.dart';

@freezed
class FriendsState with _$FriendsState {
  const factory FriendsState({
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasMore,
    @Default([]) List<Friend> friends,
    @Default(false) bool isSearchLoading,
    @Default(null) Friend? searchedFriend,
    @Default(false) bool isSentRequestLoading,
    @Default(false) bool isBlockFriendLoading,
  }) = _FriendsState;
}
