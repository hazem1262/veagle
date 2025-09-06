import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_error.freezed.dart';
part 'api_error.g.dart';

@freezed
class ApiError with _$ApiError {
  const factory ApiError({
    @JsonKey(name: 'Code') int? code,
    @JsonKey(name: 'Title') String? title,
    @JsonKey(name: 'Message') String? message,
    Map<String, dynamic>? errors,
  }) = _ApiError;

  factory ApiError.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorFromJson(json);
}
