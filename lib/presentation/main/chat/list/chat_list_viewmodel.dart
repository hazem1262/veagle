import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/auth/models/chat_token_response/chat_token_response.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/chat/list/state/chat_list_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veagle/utils/chat/chat_sdk_contract.dart';
import 'package:veagle/utils/chat/get_stream_sdk.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

final AutoDisposeStateNotifierProvider<ChatListViewModel, ChatListState> chatListViewModelProvider = StateNotifierProvider.autoDispose<ChatListViewModel, ChatListState>((ref) {
  return ChatListViewModel(
    authRepository: getIt.get(),
    chatSdkContract: getIt.get(),
    sharedPrefsManager: getIt.get(),
  );
});

class ChatListViewModel extends StateNotifier<ChatListState> with ResponseHandler {
  ChatListViewModel({
    required this.authRepository,
    required this.chatSdkContract,
    required this.sharedPrefsManager,
  }) : super(const ChatListState());
  final IAuthRepository authRepository;
  final ChatSdkContract chatSdkContract;
  final SharedPrefsManager sharedPrefsManager;

  late StreamChannelListController streamChannelListController;

  init() {
    initChannelList();
  }

  void connectUser({forceRefresh = false}) async {
    state = state.copyWith(isLoading: true);
    safeResponse(
      unSafeCall: () => authRepository.getChatToken(forceRefresh: forceRefresh),
      onSuccess: (response) async {
        final ChatTokenResponse tokenResponse = response.data;
        try {
          await chatSdkContract.logIn(
            userId: tokenResponse.userId,
            userToken: tokenResponse.chatToken.token,
            userProfilePic: (await sharedPrefsManager.getUserProfile())?.photo
          );
        } catch(e) {
          debugPrint('Error logging in user: $e');
          if(e is StreamWebSocketError && e.data?.statusCode == 401) {
            connectUser(forceRefresh: true);
          }
        }
        initChannelList();
      },
      onFailed: (e) {
        appRouter.maybePop();
      }
    );
  }

  void initChannelList() {
    try {
      streamChannelListController = StreamChannelListController(
        client: chatClient,
        filter: Filter.and([
          Filter.equal('type', 'messaging'),
          Filter.in_('members', [chatClient.state.currentUser!.id]),
        ]),
        limit: 20,
      );
      state = state.copyWith(isLoading: false);
    } catch (e, s) {
      debugPrint('Error initializing StreamChannelListController: $e, $s');
      connectUser();
    }
  }
  @override
  void dispose() {
    streamChannelListController.dispose();
    // chatSdkContract.logOut();
    super.dispose();
  }
}