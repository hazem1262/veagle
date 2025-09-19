import 'package:veagle/data/remote/auth/service/update_notifications_token_service.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class UpdateLanguageService extends BaseService {
  Future<ApiResponse> updateLanguage({required String lang}) async {
    NetworkRequest request = NetworkRequest(
        url: EndPoints.updateDeviceLanguage,
        method: RequestMethod.post,
        headers: await authenticatedHeaders,
        data: {
          "language" : lang,
          "device_id" : await getDeviceId(),
        }
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}