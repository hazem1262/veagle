import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class MarsAsReadService extends BaseService {
  Future<ApiResponse> markNotificationAsRead({required notificationId}) async {
    NetworkRequest request = NetworkRequest(
        url: '${EndPoints.notifications}/$notificationId/read',
        method: RequestMethod.post,
        headers: await authenticatedHeaders
    );
    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}