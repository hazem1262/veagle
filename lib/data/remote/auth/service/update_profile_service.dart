import 'package:dio/dio.dart';
import 'package:veagle/data/remote/auth/models/update_profile_request/update_profile_request.dart';
import 'package:veagle/data/remote/auth/models/user/user.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class UpdateProfileService extends BaseService {
  Future<ApiResponse> updateProfile({required UpdateProfileRequest request}) async {
    Map<String, dynamic> formFields = {};
    if(request.profileImagePath != null) {
      String fileName = request.profileImagePath!.split('/').last;
      formFields.addAll({
        "photo": await MultipartFile.fromFile(
          request.profileImagePath!,
          filename: fileName,
        ),
      });
    }
    if(request.language != null) {
      formFields.addAll({
        "language": request.language,
      });
    }
    FormData formData = FormData.fromMap(formFields);

    NetworkRequest networkRequest = NetworkRequest(
      url: EndPoints.profile,
      method: RequestMethod.post,
      headers: await authenticatedHeaders,
      requestDataType: RequestDataType.formData,
      data: formData
    );

    ApiResponse response = await networkManager.perform(request: networkRequest);

    if (response.data != null) {
      User user = User.fromJson(response.data);
      final parsedResponse = response.copyWith(data: user);
      return parsedResponse;
    }

    return response;
  }
}