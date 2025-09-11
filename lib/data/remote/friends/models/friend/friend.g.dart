// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FriendImpl _$$FriendImplFromJson(Map<String, dynamic> json) => _$FriendImpl(
      id: (json['id'] as num?)?.toInt(),
      uuid: json['uuid'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      photo: json['photo'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      actionAt: json['action_at'] == null
          ? null
          : DateTime.parse(json['action_at'] as String),
      status: json['status'] as String?,
      statusTranslation: json['status_translation'] as String?,
    );

Map<String, dynamic> _$$FriendImplToJson(_$FriendImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'name': instance.name,
      'phone': instance.phone,
      'photo': instance.photo,
      'created_at': instance.createdAt?.toIso8601String(),
      'action_at': instance.actionAt?.toIso8601String(),
      'status': instance.status,
      'status_translation': instance.statusTranslation,
    };
