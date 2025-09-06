// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NetworkRequestImpl _$$NetworkRequestImplFromJson(Map<String, dynamic> json) =>
    _$NetworkRequestImpl(
      url: json['url'] as String,
      method: $enumDecode(_$RequestMethodEnumMap, json['method']),
      data: json['data'],
      requestDataType: $enumDecodeNullable(
              _$RequestDataTypeEnumMap, json['requestDataType']) ??
          RequestDataType.json,
      responseType:
          $enumDecodeNullable(_$ResponseTypeEnumMap, json['responseType']) ??
              ResponseType.json,
      queryParams: (json['queryParams'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
      headers: json['headers'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$NetworkRequestImplToJson(
        _$NetworkRequestImpl instance) =>
    <String, dynamic>{
      'url': instance.url,
      'method': _$RequestMethodEnumMap[instance.method]!,
      'data': instance.data,
      'requestDataType': _$RequestDataTypeEnumMap[instance.requestDataType]!,
      'responseType': _$ResponseTypeEnumMap[instance.responseType]!,
      'queryParams': instance.queryParams,
      'headers': instance.headers,
    };

const _$RequestMethodEnumMap = {
  RequestMethod.get: 'get',
  RequestMethod.post: 'post',
  RequestMethod.put: 'put',
  RequestMethod.delete: 'delete',
};

const _$RequestDataTypeEnumMap = {
  RequestDataType.json: 'json',
  RequestDataType.formData: 'formData',
};

const _$ResponseTypeEnumMap = {
  ResponseType.json: 'json',
  ResponseType.stream: 'stream',
  ResponseType.plain: 'plain',
  ResponseType.bytes: 'bytes',
};
