// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatTokenImpl _$$ChatTokenImplFromJson(Map<String, dynamic> json) =>
    _$ChatTokenImpl(
      token: json['token'] as String,
      expiresAt: json['expires_at'] as num,
      expiresAtFormatted: json['expires_at_formatted'] as String,
    );

Map<String, dynamic> _$$ChatTokenImplToJson(_$ChatTokenImpl instance) =>
    <String, dynamic>{
      'token': instance.token,
      'expires_at': instance.expiresAt,
      'expires_at_formatted': instance.expiresAtFormatted,
    };
