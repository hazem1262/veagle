import 'package:veagle/data/remote/auth/models/auth_response/auth_response.dart';
import 'package:veagle/data/remote/auth/models/register_request/register_request.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class SignupService extends BaseService {
  Future<ApiResponse> signup({required RegisterRequest signupRequest}) async {
    NetworkRequest request = NetworkRequest(
      url: EndPoints.signup,
      method: RequestMethod.post,
      data: signupRequest.toJson(),
      headers: baseHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);

    if (response.data != null) {
      AuthResponse authResponse = AuthResponse.fromJson(response.data);
      final parsedResponse = response.copyWith(data: authResponse);
      return parsedResponse;
    }

    return response;
  }
}

