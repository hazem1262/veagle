// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VideoRequestImpl _$$VideoRequestImplFromJson(Map<String, dynamic> json) =>
    _$VideoRequestImpl(
      id: (json['id'] as num).toInt(),
      court: json['court'] == null
          ? null
          : Court.fromJson(json['court'] as Map<String, dynamic>),
      combinedVideoPath: json['combined_video_path'] as String?,
      thumbnailPath: json['thumbnail_path'] as String?,
      startDate: json['start_date'] == null
          ? null
          : DateTime.parse(json['start_date'] as String),
      endDate: json['end_date'] == null
          ? null
          : DateTime.parse(json['end_date'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$VideoRequestImplToJson(_$VideoRequestImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'court': instance.court,
      'combined_video_path': instance.combinedVideoPath,
      'thumbnail_path': instance.thumbnailPath,
      'start_date': instance.startDate?.toIso8601String(),
      'end_date': instance.endDate?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
    };
