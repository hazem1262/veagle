import 'package:flutter/cupertino.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:veagle/utils/chat/chat_sdk_contract.dart';


final chatClient = StreamChatClient(
  'kd4kavk9tf7h',
  logLevel: Level.INFO,
);

class GetStreamSdk implements ChatSdkContract {

  @override
  Future<void> logIn({
    required String userId,
    required String userToken,
    required String? userProfilePic
  }) async {
    try {
      chatClient.closeConnection();
      await chatClient.connectUser(
        User(id: userId, image: userProfilePic),
        userToken,
      );
    } catch(e) {
      debugPrint('Error connecting user: $e');
      rethrow;
    }
  }

  @override
  Future<void> initialize(String apiKey) {
    // TODO: implement initialize
    throw UnimplementedError();
  }

  @override
  Future<String> receiveMessage() {
    // TODO: implement receiveMessage
    throw UnimplementedError();
  }

  @override
  Future<void> sendMessage(String message) {
    // TODO: implement sendMessage
    throw UnimplementedError();
  }

  @override
  Future<void> logOut() {
    return chatClient.disconnectUser();
  }

  @override
  Future<void> updateUser({required String userId, required String userToken, required String userProfilePic}) async {
    await chatClient.updateUser(
      User(id: userId, image: userProfilePic),
    );
  }
}