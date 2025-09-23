abstract class ChatSdkContract {
  Future<void> logIn({
    required String userId,
    required String userToken,
    required String? userProfilePic
  });
  Future<void> updateUser({required String userId, required String userToken, required String userProfilePic});
  Future<void> logOut();
  Future<void> initialize(String apiKey);
  Future<void> sendMessage(String message);
  Future<String> receiveMessage();
}