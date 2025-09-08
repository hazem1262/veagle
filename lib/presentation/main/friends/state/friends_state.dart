import 'package:freezed_annotation/freezed_annotation.dart';

part 'friends_state.freezed.dart';

@freezed
class FriendsState with _$FriendsState {
  const factory FriendsState({
    @Default(false) bool isLoading,
  }) = _FriendsState;
}
