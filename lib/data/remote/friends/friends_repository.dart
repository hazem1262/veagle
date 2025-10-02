import 'package:veagle/data/remote/friends/i_friends_repository.dart';
import 'package:veagle/data/remote/friends/services/block_friend_service.dart';
import 'package:veagle/data/remote/friends/services/friends_list_service.dart';
import 'package:veagle/data/remote/friends/services/reject_friend_request_service.dart';
import 'package:veagle/data/remote/friends/services/search_friends_service.dart';
import 'package:veagle/data/remote/friends/services/send_accept_friend_request_service.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';

class FriendsRepository implements IFriendsRepository {
  final FriendsListService _friendsListService = FriendsListService();
  final SearchFriendsService _searchFriendsService = SearchFriendsService();
  final RejectFriendRequestService _rejectFriendRequestService = RejectFriendRequestService();
  final SendAcceptFriendRequestService _sendAcceptFriendRequestService = SendAcceptFriendRequestService();
  final BlockFriendService _blockFriendService = BlockFriendService();

  @override
  Future<ApiResponse> acceptFriendRequest({required String userId}) {
    return _sendAcceptFriendRequestService.sendAcceptRequest(uuid: userId);
  }

  @override
  Future<ApiResponse> declineFriendRequest({required String userId}) {
    return _rejectFriendRequestService.rejectFriendRequest(uuid: userId);
  }

  @override
  Future<ApiResponse> getFriendsList({String? searchQuery, required int page}) {
    return _friendsListService.getFriendsList(page: page, searchQuery: searchQuery);
  }

  @override
  Future<ApiResponse> sendFriendRequest({required String userId}) {
    return _sendAcceptFriendRequestService.sendAcceptRequest(uuid: userId);
  }

  @override
  Future<ApiResponse> searchFriends({String? searchQuery}) {
    return _searchFriendsService.searchFriends(query: searchQuery ?? '');
  }

  @override
  Future<ApiResponse> blockFriend({required String userId}) {
    return _blockFriendService.blockFriend(uuid: userId);
  }

}