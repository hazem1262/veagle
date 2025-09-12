import 'package:veagle/data/utils/api_response/api_response.dart';

abstract class INotificationsRepository {
  Future<ApiResponse> getNotifications({required int page});
  Future<ApiResponse> markAsRead({required String notificationId});
}