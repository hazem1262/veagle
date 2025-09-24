// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_token_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChatTokenResponseImpl _$$ChatTokenResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ChatTokenResponseImpl(
  userId: json['user_id'] as String,
  chatToken: ChatToken.fromJson(json['token'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$ChatTokenResponseImplToJson(
  _$ChatTokenResponseImpl instance,
) => <String, dynamic>{'user_id': instance.userId, 'token': instance.chatToken};
