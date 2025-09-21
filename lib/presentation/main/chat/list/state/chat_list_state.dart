import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_list_state.freezed.dart';

@freezed
class ChatListState with _$ChatListState {
  const factory ChatListState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
  }) = _ChatListState;
}
