import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class RejectVideoShareService extends BaseService {
  Future<ApiResponse> rejectShareVideo({
    required int matchId,
  }) async {

    NetworkRequest request = NetworkRequest(
        url: '${EndPoints.shareVideo}/$matchId/reject',
        method: RequestMethod.post,
        headers: await authenticatedHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}