import 'package:veagle/data/remote/friends/models/friend/friend.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class RejectFriendRequestService extends BaseService {
  Future<ApiResponse> rejectFriendRequest({required uuid}) async {
    NetworkRequest request = NetworkRequest(
        url: EndPoints.rejectFriendRequest,
        method: RequestMethod.post,
        data: {'friend_uuid': uuid},
        headers: await authenticatedHeaders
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