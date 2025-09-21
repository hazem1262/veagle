import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/presentation/main/chat/list/state/chat_list_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final AutoDisposeStateNotifierProvider<ChatListViewModel, ChatListState> chatListViewModelProvider = StateNotifierProvider.autoDispose<ChatListViewModel, ChatListState>((ref) {
  return ChatListViewModel();
});

class ChatListViewModel extends StateNotifier<ChatListState> with ResponseHandler {
  ChatListViewModel() : super(const ChatListState());
}