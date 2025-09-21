import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/presentation/main/chat/new_chat/state/new_chat_state.dart';

final AutoDisposeStateNotifierProvider<NewChatViewModel, NewChatState> newChatViewModelProvider = StateNotifierProvider.autoDispose<NewChatViewModel, NewChatState>((ref) {
  return NewChatViewModel();
});

class NewChatViewModel extends StateNotifier<NewChatState> with ResponseHandler {
  NewChatViewModel() : super(const NewChatState());
}