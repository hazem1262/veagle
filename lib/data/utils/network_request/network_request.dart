import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_request.freezed.dart';
part 'network_request.g.dart';

enum RequestMethod { get, post, put, delete }

enum RequestDataType { json, formData }

@freezed
class NetworkRequest with _$NetworkRequest {
  const factory NetworkRequest({
    required String url,
    required RequestMethod method,
    dynamic data,
    @Default(RequestDataType.json) RequestDataType requestDataType,
    @Default(ResponseType.json) ResponseType responseType,
    Map<String, String>? queryParams,
    Map<String, dynamic>? headers,
  }) = _NetworkRequest;

  factory NetworkRequest.fromJson(Map<String, dynamic> json) =>
      _$NetworkRequestFromJson(json);
}
