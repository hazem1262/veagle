import 'package:veagle/data/remote/auth/models/chat_token/chat_token.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class GetChatTokenService extends BaseService {
  Future<ApiResponse> getChatToken() async {
    NetworkRequest request = NetworkRequest(
        url: EndPoints.chatToken,
        method: RequestMethod.get,
        headers: await authenticatedHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);

    if (response.data != null) {
      ChatToken token = ChatToken.fromJson(response.data);
      final parsedResponse = response.copyWith(data: token);
      return parsedResponse;
    }

    return response;
  }
}