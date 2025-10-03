abstract class EndPoints {
  static const String baseUrl = 'https://api.veagle.sa/api/v1/';
  static const String login = 'player/login';
  static const String forgotPassword = 'player/forgot-password';
  static const String logout = 'player/logout';
  static const String deleteAccount = 'player/account';
  static const String deleteProfilePicture = 'player/remove-photo';
  static const String signup = 'player/register';
  static const String profile = 'player/me';
  static const String chatToken = 'player/chat/token';
  static const String myMatches = 'player/videos';
  static const String sharedWithMeMatches = 'player/video-shares';
  static const String friends = 'player/friendships';
  static const String searchFriends = 'player/friendships/search';
  static const String rejectFriendRequest = 'player/friendships/reject';
  static const String blockFriend = 'player/friendships/block';
  static const String shareVideo = 'player/video-shares';
  static const String notifications = 'player/notifications';
  static const String updateFCMToken = 'player/fcm-token';
  static const String updateDeviceLanguage = 'player/devices';
  static const String reportVideoReasons = 'player/videos/report/reasons';
  static const String reportVideo = 'player/videos/report/own';
}