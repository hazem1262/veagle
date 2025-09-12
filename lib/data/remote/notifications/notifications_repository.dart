import 'package:veagle/data/remote/notifications/i_notifications_repository.dart';
import 'package:veagle/data/remote/notifications/services/mark_as_read_sercice.dart';
import 'package:veagle/data/remote/notifications/services/notifications_list_service.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';

class NotificationsRepository implements INotificationsRepository {

  final NotificationsListService _notificationsListService = NotificationsListService();
  final MarsAsReadService _markAsReadService = MarsAsReadService();

  @override
  Future<ApiResponse> getNotifications({required int page}) {
    return _notificationsListService.getNotificationsList(page: page);
  }

  @override
  Future<ApiResponse> markAsRead({required String notificationId}) {
    return _markAsReadService.markNotificationAsRead(notificationId: notificationId);
  }
}