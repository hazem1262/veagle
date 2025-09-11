import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class FriendsListService extends BaseService {
  Future<ApiResponse> getFriendsList({String? searchQuery, required int page}) async {
    NetworkRequest request = NetworkRequest(
      url: EndPoints.friends,
      method: RequestMethod.get,
      headers: await authenticatedHeaders,
      queryParams: {
        if (searchQuery != null) 'search': searchQuery,
        'page': page.toString(),
      },
    );

    ApiResponse response = await networkManager.perform(request: request);

    if(response.data != null) {
      List<Friend> friends = (response.data as List).map((e) => Friend.fromJson(e)).toList();
      final parsedResponse = response.copyWith(data: friends);
      return parsedResponse;
    }
    return response;
  }
}