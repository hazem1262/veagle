import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/auth/models/chat_token_response/chat_token_response.dart';
import 'package:veagle/data/utils/response_handler.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/presentation/main/chat/new_chat/state/new_chat_state.dart';
import 'package:veagle/utils/chat/chat_sdk_contract.dart';
import 'package:veagle/utils/chat/get_stream_sdk.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';

final AutoDisposeStateNotifierProvider<NewChatViewModel, NewChatState> newChatViewModelProvider = StateNotifierProvider.autoDispose<NewChatViewModel, NewChatState>((ref) {
  return NewChatViewModel(
    authRepository: getIt.get(),
    chatSdkContract: getIt.get(),
    sharedPrefsManager: getIt.get(),
  );
});

class NewChatViewModel extends StateNotifier<NewChatState> with ResponseHandler {
  NewChatViewModel({
    required this.authRepository,
    required this.chatSdkContract,
    required this.sharedPrefsManager,
  }) : super(const NewChatState());

  final IAuthRepository authRepository;
  final ChatSdkContract chatSdkContract;
  final SharedPrefsManager sharedPrefsManager;
  late Channel channel;
  init(String friendId) {
    connectUser(friendId: friendId);
  }

  void connectUser({required String friendId, forceRefresh = false}) async {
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
              connectUser(friendId: friendId, forceRefresh: true);
            }
          }

          channel = await openDirectMessageChannel(friendId);
          state = state.copyWith(isLoading: false);
        },
        onFailed: (e) {
          appRouter.maybePop();
        }
    );
  }

  Future<Channel> openDirectMessageChannel(String friendId,) async {
    try {
      final me = chatClient.state.currentUser?.id;
      if (me == null) {
        throw StateError('No connected user. Call client.connectUser(...) first.');
      }
      debugPrint('Opening channel with $friendId');
      // Distinct 1:1 channel: no explicit id + members => Stream dedupes by members.
      final channel = chatClient.channel(
        'messaging',
        extraData: {
          'members': [me, friendId],
        },
      );

      // `watch()` will create (if absent) and start streaming events.
      await channel.watch();
      return channel;
    } catch(e,s) {
      debugPrint('Error opening channel with $friendId: $e\n$s');
      rethrow;
    }
  }

  @override
  void dispose() {
    // chatSdkContract.logOut();
    super.dispose();
  }
}