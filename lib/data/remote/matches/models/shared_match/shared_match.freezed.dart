// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_match.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SharedMatch _$SharedMatchFromJson(Map<String, dynamic> json) {
  return _SharedMatch.fromJson(json);
}

/// @nodoc
mixin _$SharedMatch {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'video_request')
  VideoRequest? get videoRequest => throw _privateConstructorUsedError;
  @JsonKey(name: 'shared_by')
  SharedBy? get sharedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SharedMatch to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SharedMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SharedMatchCopyWith<SharedMatch> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SharedMatchCopyWith<$Res> {
  factory $SharedMatchCopyWith(
    SharedMatch value,
    $Res Function(SharedMatch) then,
  ) = _$SharedMatchCopyWithImpl<$Res, SharedMatch>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'video_request') VideoRequest? videoRequest,
    @JsonKey(name: 'shared_by') SharedBy? sharedBy,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });

  $VideoRequestCopyWith<$Res>? get videoRequest;
  $SharedByCopyWith<$Res>? get sharedBy;
}

/// @nodoc
class _$SharedMatchCopyWithImpl<$Res, $Val extends SharedMatch>
    implements $SharedMatchCopyWith<$Res> {
  _$SharedMatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SharedMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? videoRequest = freezed,
    Object? sharedBy = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            videoRequest: freezed == videoRequest
                ? _value.videoRequest
                : videoRequest // ignore: cast_nullable_to_non_nullable
                      as VideoRequest?,
            sharedBy: freezed == sharedBy
                ? _value.sharedBy
                : sharedBy // ignore: cast_nullable_to_non_nullable
                      as SharedBy?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }

  /// Create a copy of SharedMatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VideoRequestCopyWith<$Res>? get videoRequest {
    if (_value.videoRequest == null) {
      return null;
    }

    return $VideoRequestCopyWith<$Res>(_value.videoRequest!, (value) {
      return _then(_value.copyWith(videoRequest: value) as $Val);
    });
  }

  /// Create a copy of SharedMatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SharedByCopyWith<$Res>? get sharedBy {
    if (_value.sharedBy == null) {
      return null;
    }

    return $SharedByCopyWith<$Res>(_value.sharedBy!, (value) {
      return _then(_value.copyWith(sharedBy: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SharedMatchImplCopyWith<$Res>
    implements $SharedMatchCopyWith<$Res> {
  factory _$$SharedMatchImplCopyWith(
    _$SharedMatchImpl value,
    $Res Function(_$SharedMatchImpl) then,
  ) = __$$SharedMatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'video_request') VideoRequest? videoRequest,
    @JsonKey(name: 'shared_by') SharedBy? sharedBy,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  });

  @override
  $VideoRequestCopyWith<$Res>? get videoRequest;
  @override
  $SharedByCopyWith<$Res>? get sharedBy;
}

/// @nodoc
class __$$SharedMatchImplCopyWithImpl<$Res>
    extends _$SharedMatchCopyWithImpl<$Res, _$SharedMatchImpl>
    implements _$$SharedMatchImplCopyWith<$Res> {
  __$$SharedMatchImplCopyWithImpl(
    _$SharedMatchImpl _value,
    $Res Function(_$SharedMatchImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SharedMatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? videoRequest = freezed,
    Object? sharedBy = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$SharedMatchImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        videoRequest: freezed == videoRequest
            ? _value.videoRequest
            : videoRequest // ignore: cast_nullable_to_non_nullable
                  as VideoRequest?,
        sharedBy: freezed == sharedBy
            ? _value.sharedBy
            : sharedBy // ignore: cast_nullable_to_non_nullable
                  as SharedBy?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SharedMatchImpl implements _SharedMatch {
  const _$SharedMatchImpl({
    required this.id,
    @JsonKey(name: 'video_request') this.videoRequest,
    @JsonKey(name: 'shared_by') this.sharedBy,
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'updated_at') this.updatedAt,
  });

  factory _$SharedMatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$SharedMatchImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'video_request')
  final VideoRequest? videoRequest;
  @override
  @JsonKey(name: 'shared_by')
  final SharedBy? sharedBy;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SharedMatch(id: $id, videoRequest: $videoRequest, sharedBy: $sharedBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SharedMatchImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.videoRequest, videoRequest) ||
                other.videoRequest == videoRequest) &&
            (identical(other.sharedBy, sharedBy) ||
                other.sharedBy == sharedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    videoRequest,
    sharedBy,
    createdAt,
    updatedAt,
  );

  /// Create a copy of SharedMatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SharedMatchImplCopyWith<_$SharedMatchImpl> get copyWith =>
      __$$SharedMatchImplCopyWithImpl<_$SharedMatchImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SharedMatchImplToJson(this);
  }
}

abstract class _SharedMatch implements SharedMatch {
  const factory _SharedMatch({
    required final int id,
    @JsonKey(name: 'video_request') final VideoRequest? videoRequest,
    @JsonKey(name: 'shared_by') final SharedBy? sharedBy,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
    @JsonKey(name: 'updated_at') final DateTime? updatedAt,
  }) = _$SharedMatchImpl;

  factory _SharedMatch.fromJson(Map<String, dynamic> json) =
      _$SharedMatchImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'video_request')
  VideoRequest? get videoRequest;
  @override
  @JsonKey(name: 'shared_by')
  SharedBy? get sharedBy;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of SharedMatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SharedMatchImplCopyWith<_$SharedMatchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
