// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_by.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SharedByImpl _$$SharedByImplFromJson(Map<String, dynamic> json) =>
    _$SharedByImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      uuid: json['uuid'] as String?,
      photo: json['photo'] as String?,
    );

Map<String, dynamic> _$$SharedByImplToJson(_$SharedByImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'uuid': instance.uuid,
      'photo': instance.photo,
    };
