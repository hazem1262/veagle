import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class ForgotPasswordService extends BaseService {
  Future<ApiResponse> forgotPassword({required String email}) async {
    NetworkRequest request = NetworkRequest(
        url: EndPoints.forgotPassword,
        method: RequestMethod.post,
        data: {
          'email': email,
        }
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}