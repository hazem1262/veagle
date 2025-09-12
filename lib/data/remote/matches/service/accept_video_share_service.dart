import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class AcceptVideoShareService extends BaseService {
  Future<ApiResponse> acceptShareVideo({
    required int matchId,
  }) async {

    NetworkRequest request = NetworkRequest(
        url: '${EndPoints.shareVideo}/$matchId/accept',
        method: RequestMethod.post,
        headers: await authenticatedHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}