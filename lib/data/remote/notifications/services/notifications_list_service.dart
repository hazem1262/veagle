import 'package:veagle/data/remote/notifications/models/notification/notification.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class NotificationsListService extends BaseService {
  Future<ApiResponse> getNotificationsList({required int page}) async {
    NetworkRequest request = NetworkRequest(
      url: EndPoints.notifications,
      method: RequestMethod.get,
      headers: await authenticatedHeaders,
      queryParams: {
        'page': page.toString(),
      },
    );

    ApiResponse response = await networkManager.perform(request: request);

    if(response.data != null) {
      List<Notification> notifications = (response.data as List).map((e) => Notification.fromJson(e)).toList();
      final parsedResponse = response.copyWith(data: notifications);
      return parsedResponse;
    }
    return response;
  }
}