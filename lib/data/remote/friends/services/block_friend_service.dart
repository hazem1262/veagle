import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class BlockFriendService extends BaseService {
  Future<ApiResponse> blockFriend({required String uuid}) async {
    NetworkRequest request = NetworkRequest(
        url: EndPoints.blockFriend,
        method: RequestMethod.post,
        data: {'friend_uuid': uuid},
        headers: await authenticatedHeaders
    );
    ApiResponse response = await networkManager.perform(request: request);
    return response;
  }
}