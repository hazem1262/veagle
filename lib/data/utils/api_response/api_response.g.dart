// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApiResponseImpl<T> _$$ApiResponseImplFromJson<T>(Map<String, dynamic> json) =>
    _$ApiResponseImpl<T>(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: _$JsonConverterFromJson<Object, T>(
          json['data'], Converter<T?>().fromJson),
    );

Map<String, dynamic> _$$ApiResponseImplToJson<T>(
        _$ApiResponseImpl<T> instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': _$JsonConverterToJson<Object, T>(
          instance.data, Converter<T?>().toJson),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
