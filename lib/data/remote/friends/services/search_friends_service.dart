import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class SearchFriendsService extends BaseService {
  Future<ApiResponse> searchFriends({required String query,}) async {
    NetworkRequest request = NetworkRequest(
      url: EndPoints.searchFriends,
      method: RequestMethod.get,
      headers: await authenticatedHeaders,
      queryParams: {
        'friend_uuid': query,
      },
    );

    ApiResponse response = await networkManager.perform(request: request);

    if(response.data != null) {
      Friend friend = Friend.fromJson(response.data);
      final parsedResponse = response.copyWith(data: friend);
      return parsedResponse;
    }
    return response;
  }
}