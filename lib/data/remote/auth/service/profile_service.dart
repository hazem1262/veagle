import 'package:veagle/data/remote/auth/models/user/user.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class ProfileService extends BaseService {
  Future<ApiResponse> getProfile() async {
    NetworkRequest request = NetworkRequest(
      url: EndPoints.profile,
      method: RequestMethod.get,
      headers: await authenticatedHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);

    if (response.data != null) {
      User user = User.fromJson(response.data);
      final parsedResponse = response.copyWith(data: user);
      return parsedResponse;
    }

    return response;
  }
}