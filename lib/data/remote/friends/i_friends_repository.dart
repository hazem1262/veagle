import 'package:veagle/data/utils/api_response/api_response.dart';

abstract class IFriendsRepository {
  Future<ApiResponse> getFriendsList({String? searchQuery,required int page});
  Future<ApiResponse> searchFriends({String? searchQuery,});
  Future<ApiResponse> sendFriendRequest({required String userId});
  Future<ApiResponse> acceptFriendRequest({required String userId});
  Future<ApiResponse> declineFriendRequest({required String userId});
  Future<ApiResponse> blockFriend({required String userId});
}