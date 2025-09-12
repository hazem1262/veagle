import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/notifications/models/notification/notification.dart';

part 'notifications_state.freezed.dart';

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default(false) bool isLoading,
    @Default([]) List<Notification> notifications,
  }) = _NotificationsState;
}
