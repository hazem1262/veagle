import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/notifications/models/notification/notification.dart';

part 'notifications_state.freezed.dart';

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasMore,
    @Default([]) List<Notification> notifications,
    @Default([]) List<int> acceptedRequestsIds,
    @Default([]) List<int> rejectedRequestsIds,
  }) = _NotificationsState;
}
