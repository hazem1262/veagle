import 'package:freezed_annotation/freezed_annotation.dart';

part 'friend.freezed.dart';
part 'friend.g.dart';

@freezed
class Friend with _$Friend {
  const factory Friend({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'uuid') String? uuid,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'phone') String? phone,
    @JsonKey(name: 'photo') String? photo,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'action_at') DateTime? actionAt,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'status_translation') String? statusTranslation,
  }) = _Friend;

  factory Friend.fromJson(Map<String, dynamic> json) => _$FriendFromJson(json);
}
