abstract class ChatSdkContract {
  Future<void> logIn({required String userId, required String userToken});
  Future<void> initialize(String apiKey);
  Future<void> sendMessage(String message);
  Future<String> receiveMessage();
}