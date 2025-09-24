// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_token.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ChatToken _$ChatTokenFromJson(Map<String, dynamic> json) {
  return _ChatToken.fromJson(json);
}

/// @nodoc
mixin _$ChatToken {
  @JsonKey(name: 'token')
  String get token => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  num get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at_formatted')
  String get expiresAtFormatted => throw _privateConstructorUsedError;

  /// Serializes this ChatToken to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ChatToken
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatTokenCopyWith<ChatToken> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatTokenCopyWith<$Res> {
  factory $ChatTokenCopyWith(ChatToken value, $Res Function(ChatToken) then) =
      _$ChatTokenCopyWithImpl<$Res, ChatToken>;
  @useResult
  $Res call({
    @JsonKey(name: 'token') String token,
    @JsonKey(name: 'expires_at') num expiresAt,
    @JsonKey(name: 'expires_at_formatted') String expiresAtFormatted,
  });
}

/// @nodoc
class _$ChatTokenCopyWithImpl<$Res, $Val extends ChatToken>
    implements $ChatTokenCopyWith<$Res> {
  _$ChatTokenCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatToken
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? expiresAt = null,
    Object? expiresAtFormatted = null,
  }) {
    return _then(
      _value.copyWith(
            token: null == token
                ? _value.token
                : token // ignore: cast_nullable_to_non_nullable
                      as String,
            expiresAt: null == expiresAt
                ? _value.expiresAt
                : expiresAt // ignore: cast_nullable_to_non_nullable
                      as num,
            expiresAtFormatted: null == expiresAtFormatted
                ? _value.expiresAtFormatted
                : expiresAtFormatted // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChatTokenImplCopyWith<$Res>
    implements $ChatTokenCopyWith<$Res> {
  factory _$$ChatTokenImplCopyWith(
    _$ChatTokenImpl value,
    $Res Function(_$ChatTokenImpl) then,
  ) = __$$ChatTokenImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'token') String token,
    @JsonKey(name: 'expires_at') num expiresAt,
    @JsonKey(name: 'expires_at_formatted') String expiresAtFormatted,
  });
}

/// @nodoc
class __$$ChatTokenImplCopyWithImpl<$Res>
    extends _$ChatTokenCopyWithImpl<$Res, _$ChatTokenImpl>
    implements _$$ChatTokenImplCopyWith<$Res> {
  __$$ChatTokenImplCopyWithImpl(
    _$ChatTokenImpl _value,
    $Res Function(_$ChatTokenImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ChatToken
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? expiresAt = null,
    Object? expiresAtFormatted = null,
  }) {
    return _then(
      _$ChatTokenImpl(
        token: null == token
            ? _value.token
            : token // ignore: cast_nullable_to_non_nullable
                  as String,
        expiresAt: null == expiresAt
            ? _value.expiresAt
            : expiresAt // ignore: cast_nullable_to_non_nullable
                  as num,
        expiresAtFormatted: null == expiresAtFormatted
            ? _value.expiresAtFormatted
            : expiresAtFormatted // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatTokenImpl implements _ChatToken {
  const _$ChatTokenImpl({
    @JsonKey(name: 'token') required this.token,
    @JsonKey(name: 'expires_at') required this.expiresAt,
    @JsonKey(name: 'expires_at_formatted') required this.expiresAtFormatted,
  });

  factory _$ChatTokenImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatTokenImplFromJson(json);

  @override
  @JsonKey(name: 'token')
  final String token;
  @override
  @JsonKey(name: 'expires_at')
  final num expiresAt;
  @override
  @JsonKey(name: 'expires_at_formatted')
  final String expiresAtFormatted;

  @override
  String toString() {
    return 'ChatToken(token: $token, expiresAt: $expiresAt, expiresAtFormatted: $expiresAtFormatted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatTokenImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.expiresAtFormatted, expiresAtFormatted) ||
                other.expiresAtFormatted == expiresAtFormatted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, token, expiresAt, expiresAtFormatted);

  /// Create a copy of ChatToken
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatTokenImplCopyWith<_$ChatTokenImpl> get copyWith =>
      __$$ChatTokenImplCopyWithImpl<_$ChatTokenImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatTokenImplToJson(this);
  }
}

abstract class _ChatToken implements ChatToken {
  const factory _ChatToken({
    @JsonKey(name: 'token') required final String token,
    @JsonKey(name: 'expires_at') required final num expiresAt,
    @JsonKey(name: 'expires_at_formatted')
    required final String expiresAtFormatted,
  }) = _$ChatTokenImpl;

  factory _ChatToken.fromJson(Map<String, dynamic> json) =
      _$ChatTokenImpl.fromJson;

  @override
  @JsonKey(name: 'token')
  String get token;
  @override
  @JsonKey(name: 'expires_at')
  num get expiresAt;
  @override
  @JsonKey(name: 'expires_at_formatted')
  String get expiresAtFormatted;

  /// Create a copy of ChatToken
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatTokenImplCopyWith<_$ChatTokenImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
