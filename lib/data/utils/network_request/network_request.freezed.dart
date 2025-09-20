// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

NetworkRequest _$NetworkRequestFromJson(Map<String, dynamic> json) {
  return _NetworkRequest.fromJson(json);
}

/// @nodoc
mixin _$NetworkRequest {
  String get url => throw _privateConstructorUsedError;
  RequestMethod get method => throw _privateConstructorUsedError;
  dynamic get data => throw _privateConstructorUsedError;
  RequestDataType get requestDataType => throw _privateConstructorUsedError;
  ResponseType get responseType => throw _privateConstructorUsedError;
  Map<String, String>? get queryParams => throw _privateConstructorUsedError;
  Map<String, dynamic>? get headers => throw _privateConstructorUsedError;

  /// Serializes this NetworkRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NetworkRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NetworkRequestCopyWith<NetworkRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkRequestCopyWith<$Res> {
  factory $NetworkRequestCopyWith(
    NetworkRequest value,
    $Res Function(NetworkRequest) then,
  ) = _$NetworkRequestCopyWithImpl<$Res, NetworkRequest>;
  @useResult
  $Res call({
    String url,
    RequestMethod method,
    dynamic data,
    RequestDataType requestDataType,
    ResponseType responseType,
    Map<String, String>? queryParams,
    Map<String, dynamic>? headers,
  });
}

/// @nodoc
class _$NetworkRequestCopyWithImpl<$Res, $Val extends NetworkRequest>
    implements $NetworkRequestCopyWith<$Res> {
  _$NetworkRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NetworkRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? method = null,
    Object? data = freezed,
    Object? requestDataType = null,
    Object? responseType = null,
    Object? queryParams = freezed,
    Object? headers = freezed,
  }) {
    return _then(
      _value.copyWith(
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            method: null == method
                ? _value.method
                : method // ignore: cast_nullable_to_non_nullable
                      as RequestMethod,
            data: freezed == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            requestDataType: null == requestDataType
                ? _value.requestDataType
                : requestDataType // ignore: cast_nullable_to_non_nullable
                      as RequestDataType,
            responseType: null == responseType
                ? _value.responseType
                : responseType // ignore: cast_nullable_to_non_nullable
                      as ResponseType,
            queryParams: freezed == queryParams
                ? _value.queryParams
                : queryParams // ignore: cast_nullable_to_non_nullable
                      as Map<String, String>?,
            headers: freezed == headers
                ? _value.headers
                : headers // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NetworkRequestImplCopyWith<$Res>
    implements $NetworkRequestCopyWith<$Res> {
  factory _$$NetworkRequestImplCopyWith(
    _$NetworkRequestImpl value,
    $Res Function(_$NetworkRequestImpl) then,
  ) = __$$NetworkRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String url,
    RequestMethod method,
    dynamic data,
    RequestDataType requestDataType,
    ResponseType responseType,
    Map<String, String>? queryParams,
    Map<String, dynamic>? headers,
  });
}

/// @nodoc
class __$$NetworkRequestImplCopyWithImpl<$Res>
    extends _$NetworkRequestCopyWithImpl<$Res, _$NetworkRequestImpl>
    implements _$$NetworkRequestImplCopyWith<$Res> {
  __$$NetworkRequestImplCopyWithImpl(
    _$NetworkRequestImpl _value,
    $Res Function(_$NetworkRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NetworkRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? method = null,
    Object? data = freezed,
    Object? requestDataType = null,
    Object? responseType = null,
    Object? queryParams = freezed,
    Object? headers = freezed,
  }) {
    return _then(
      _$NetworkRequestImpl(
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        method: null == method
            ? _value.method
            : method // ignore: cast_nullable_to_non_nullable
                  as RequestMethod,
        data: freezed == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        requestDataType: null == requestDataType
            ? _value.requestDataType
            : requestDataType // ignore: cast_nullable_to_non_nullable
                  as RequestDataType,
        responseType: null == responseType
            ? _value.responseType
            : responseType // ignore: cast_nullable_to_non_nullable
                  as ResponseType,
        queryParams: freezed == queryParams
            ? _value._queryParams
            : queryParams // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>?,
        headers: freezed == headers
            ? _value._headers
            : headers // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkRequestImpl implements _NetworkRequest {
  const _$NetworkRequestImpl({
    required this.url,
    required this.method,
    this.data,
    this.requestDataType = RequestDataType.json,
    this.responseType = ResponseType.json,
    final Map<String, String>? queryParams,
    final Map<String, dynamic>? headers,
  }) : _queryParams = queryParams,
       _headers = headers;

  factory _$NetworkRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkRequestImplFromJson(json);

  @override
  final String url;
  @override
  final RequestMethod method;
  @override
  final dynamic data;
  @override
  @JsonKey()
  final RequestDataType requestDataType;
  @override
  @JsonKey()
  final ResponseType responseType;
  final Map<String, String>? _queryParams;
  @override
  Map<String, String>? get queryParams {
    final value = _queryParams;
    if (value == null) return null;
    if (_queryParams is EqualUnmodifiableMapView) return _queryParams;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, dynamic>? _headers;
  @override
  Map<String, dynamic>? get headers {
    final value = _headers;
    if (value == null) return null;
    if (_headers is EqualUnmodifiableMapView) return _headers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'NetworkRequest(url: $url, method: $method, data: $data, requestDataType: $requestDataType, responseType: $responseType, queryParams: $queryParams, headers: $headers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkRequestImpl &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.method, method) || other.method == method) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            (identical(other.requestDataType, requestDataType) ||
                other.requestDataType == requestDataType) &&
            (identical(other.responseType, responseType) ||
                other.responseType == responseType) &&
            const DeepCollectionEquality().equals(
              other._queryParams,
              _queryParams,
            ) &&
            const DeepCollectionEquality().equals(other._headers, _headers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    url,
    method,
    const DeepCollectionEquality().hash(data),
    requestDataType,
    responseType,
    const DeepCollectionEquality().hash(_queryParams),
    const DeepCollectionEquality().hash(_headers),
  );

  /// Create a copy of NetworkRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkRequestImplCopyWith<_$NetworkRequestImpl> get copyWith =>
      __$$NetworkRequestImplCopyWithImpl<_$NetworkRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkRequestImplToJson(this);
  }
}

abstract class _NetworkRequest implements NetworkRequest {
  const factory _NetworkRequest({
    required final String url,
    required final RequestMethod method,
    final dynamic data,
    final RequestDataType requestDataType,
    final ResponseType responseType,
    final Map<String, String>? queryParams,
    final Map<String, dynamic>? headers,
  }) = _$NetworkRequestImpl;

  factory _NetworkRequest.fromJson(Map<String, dynamic> json) =
      _$NetworkRequestImpl.fromJson;

  @override
  String get url;
  @override
  RequestMethod get method;
  @override
  dynamic get data;
  @override
  RequestDataType get requestDataType;
  @override
  ResponseType get responseType;
  @override
  Map<String, String>? get queryParams;
  @override
  Map<String, dynamic>? get headers;

  /// Create a copy of NetworkRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkRequestImplCopyWith<_$NetworkRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
