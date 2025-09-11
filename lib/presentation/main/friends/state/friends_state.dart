import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/friends/models/friend/friend.dart';

part 'friends_state.freezed.dart';

@freezed
class FriendsState with _$FriendsState {
  const factory FriendsState({
    @Default(false) bool isLoading,
    @Default([]) List<Friend> friends,
  }) = _FriendsState;
}
