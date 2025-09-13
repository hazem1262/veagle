import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification.freezed.dart';
part 'notification.g.dart';

@freezed
class Notification with _$Notification {
  const factory Notification({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'body') String? body,
    @JsonKey(name: 'data') Map<String, dynamic>? data,
    @JsonKey(name: 'is_read') bool? isRead,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Notification;

  factory Notification.fromJson(Map<String, dynamic> json) =>
      _$NotificationFromJson(json);
}


abstract class NotificationKeys {
  static const String senderPhoto = 'sender_photo';
}

abstract class NotificationAction {
  static const String friendRequest = 'friend_request';
  static const String videoShareRequest = 'video_shared_request';
}