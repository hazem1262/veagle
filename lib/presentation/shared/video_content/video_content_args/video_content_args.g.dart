// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_content_args.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VideoContentArgsImpl _$$VideoContentArgsImplFromJson(
  Map<String, dynamic> json,
) => _$VideoContentArgsImpl(
  videoUrl: json['videoUrl'] as String,
  id: (json['id'] as num?)?.toInt(),
  court: json['court'] == null
      ? null
      : Court.fromJson(json['court'] as Map<String, dynamic>),
  startDate: json['startDate'] == null
      ? null
      : DateTime.parse(json['startDate'] as String),
  sharedBy: json['sharedBy'] == null
      ? null
      : SharedBy.fromJson(json['sharedBy'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$VideoContentArgsImplToJson(
  _$VideoContentArgsImpl instance,
) => <String, dynamic>{
  'videoUrl': instance.videoUrl,
  'id': instance.id,
  'court': instance.court,
  'startDate': instance.startDate?.toIso8601String(),
  'sharedBy': instance.sharedBy,
};
