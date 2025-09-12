import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class ShareVideoService extends BaseService {
  Future<ApiResponse> shareVideo({
    required int matchId,
    required List<String> friendsIds,
  }) async {

    NetworkRequest request = NetworkRequest(
        url: '${EndPoints.shareVideo}/$matchId',
        method: RequestMethod.post,
        data: {'player_uuids': friendsIds},
        headers: await authenticatedHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}