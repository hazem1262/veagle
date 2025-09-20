// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_match.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SharedMatchImpl _$$SharedMatchImplFromJson(Map<String, dynamic> json) =>
    _$SharedMatchImpl(
      id: (json['id'] as num).toInt(),
      videoRequest: json['video_request'] == null
          ? null
          : VideoRequest.fromJson(
              json['video_request'] as Map<String, dynamic>,
            ),
      sharedBy: json['shared_by'] == null
          ? null
          : SharedBy.fromJson(json['shared_by'] as Map<String, dynamic>),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$SharedMatchImplToJson(_$SharedMatchImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'video_request': instance.videoRequest,
      'shared_by': instance.sharedBy,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
