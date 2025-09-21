import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class DeleteProfilePictureService extends BaseService {
  Future<ApiResponse> deleteProfilePicture() async {
    NetworkRequest request = NetworkRequest(
        url: EndPoints.deleteProfilePicture,
        method: RequestMethod.delete,
        headers: await authenticatedHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}