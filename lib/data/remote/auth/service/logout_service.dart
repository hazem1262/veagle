import 'package:veagle/data/remote/auth/service/update_notifications_token_service.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class LogoutService extends BaseService {
  Future<ApiResponse> logout() async {
    NetworkRequest request = NetworkRequest(
        url: EndPoints.logout,
        method: RequestMethod.post,
        headers: await authenticatedHeaders,
      data: {
        "device_type": await getDeviceId()
      }
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}