import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_chat_state.freezed.dart';

@freezed
class NewChatState with _$NewChatState {
  const factory NewChatState({
    @Default(false) bool isLoading,
    @Default(false) bool isError,
  }) = _NewChatState;
}
