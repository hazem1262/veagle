// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

VideoRequest _$VideoRequestFromJson(Map<String, dynamic> json) {
  return _VideoRequest.fromJson(json);
}

/// @nodoc
mixin _$VideoRequest {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'court')
  Court? get court => throw _privateConstructorUsedError;
  @JsonKey(name: 'combined_video_path')
  String? get combinedVideoPath => throw _privateConstructorUsedError;
  @JsonKey(name: 'thumbnail_path')
  String? get thumbnailPath => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_date')
  DateTime? get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  DateTime? get endDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this VideoRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VideoRequestCopyWith<VideoRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoRequestCopyWith<$Res> {
  factory $VideoRequestCopyWith(
    VideoRequest value,
    $Res Function(VideoRequest) then,
  ) = _$VideoRequestCopyWithImpl<$Res, VideoRequest>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'court') Court? court,
    @JsonKey(name: 'combined_video_path') String? combinedVideoPath,
    @JsonKey(name: 'thumbnail_path') String? thumbnailPath,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'end_date') DateTime? endDate,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });

  $CourtCopyWith<$Res>? get court;
}

/// @nodoc
class _$VideoRequestCopyWithImpl<$Res, $Val extends VideoRequest>
    implements $VideoRequestCopyWith<$Res> {
  _$VideoRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? court = freezed,
    Object? combinedVideoPath = freezed,
    Object? thumbnailPath = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            court: freezed == court
                ? _value.court
                : court // ignore: cast_nullable_to_non_nullable
                      as Court?,
            combinedVideoPath: freezed == combinedVideoPath
                ? _value.combinedVideoPath
                : combinedVideoPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            thumbnailPath: freezed == thumbnailPath
                ? _value.thumbnailPath
                : thumbnailPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endDate: freezed == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }

  /// Create a copy of VideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CourtCopyWith<$Res>? get court {
    if (_value.court == null) {
      return null;
    }

    return $CourtCopyWith<$Res>(_value.court!, (value) {
      return _then(_value.copyWith(court: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$VideoRequestImplCopyWith<$Res>
    implements $VideoRequestCopyWith<$Res> {
  factory _$$VideoRequestImplCopyWith(
    _$VideoRequestImpl value,
    $Res Function(_$VideoRequestImpl) then,
  ) = __$$VideoRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'court') Court? court,
    @JsonKey(name: 'combined_video_path') String? combinedVideoPath,
    @JsonKey(name: 'thumbnail_path') String? thumbnailPath,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'end_date') DateTime? endDate,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  });

  @override
  $CourtCopyWith<$Res>? get court;
}

/// @nodoc
class __$$VideoRequestImplCopyWithImpl<$Res>
    extends _$VideoRequestCopyWithImpl<$Res, _$VideoRequestImpl>
    implements _$$VideoRequestImplCopyWith<$Res> {
  __$$VideoRequestImplCopyWithImpl(
    _$VideoRequestImpl _value,
    $Res Function(_$VideoRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? court = freezed,
    Object? combinedVideoPath = freezed,
    Object? thumbnailPath = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$VideoRequestImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        court: freezed == court
            ? _value.court
            : court // ignore: cast_nullable_to_non_nullable
                  as Court?,
        combinedVideoPath: freezed == combinedVideoPath
            ? _value.combinedVideoPath
            : combinedVideoPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbnailPath: freezed == thumbnailPath
            ? _value.thumbnailPath
            : thumbnailPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endDate: freezed == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VideoRequestImpl implements _VideoRequest {
  const _$VideoRequestImpl({
    required this.id,
    @JsonKey(name: 'court') this.court,
    @JsonKey(name: 'combined_video_path') this.combinedVideoPath,
    @JsonKey(name: 'thumbnail_path') this.thumbnailPath,
    @JsonKey(name: 'start_date') this.startDate,
    @JsonKey(name: 'end_date') this.endDate,
    @JsonKey(name: 'created_at') this.createdAt,
  });

  factory _$VideoRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$VideoRequestImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'court')
  final Court? court;
  @override
  @JsonKey(name: 'combined_video_path')
  final String? combinedVideoPath;
  @override
  @JsonKey(name: 'thumbnail_path')
  final String? thumbnailPath;
  @override
  @JsonKey(name: 'start_date')
  final DateTime? startDate;
  @override
  @JsonKey(name: 'end_date')
  final DateTime? endDate;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'VideoRequest(id: $id, court: $court, combinedVideoPath: $combinedVideoPath, thumbnailPath: $thumbnailPath, startDate: $startDate, endDate: $endDate, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoRequestImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.court, court) || other.court == court) &&
            (identical(other.combinedVideoPath, combinedVideoPath) ||
                other.combinedVideoPath == combinedVideoPath) &&
            (identical(other.thumbnailPath, thumbnailPath) ||
                other.thumbnailPath == thumbnailPath) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    court,
    combinedVideoPath,
    thumbnailPath,
    startDate,
    endDate,
    createdAt,
  );

  /// Create a copy of VideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoRequestImplCopyWith<_$VideoRequestImpl> get copyWith =>
      __$$VideoRequestImplCopyWithImpl<_$VideoRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VideoRequestImplToJson(this);
  }
}

abstract class _VideoRequest implements VideoRequest {
  const factory _VideoRequest({
    required final int id,
    @JsonKey(name: 'court') final Court? court,
    @JsonKey(name: 'combined_video_path') final String? combinedVideoPath,
    @JsonKey(name: 'thumbnail_path') final String? thumbnailPath,
    @JsonKey(name: 'start_date') final DateTime? startDate,
    @JsonKey(name: 'end_date') final DateTime? endDate,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
  }) = _$VideoRequestImpl;

  factory _VideoRequest.fromJson(Map<String, dynamic> json) =
      _$VideoRequestImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'court')
  Court? get court;
  @override
  @JsonKey(name: 'combined_video_path')
  String? get combinedVideoPath;
  @override
  @JsonKey(name: 'thumbnail_path')
  String? get thumbnailPath;
  @override
  @JsonKey(name: 'start_date')
  DateTime? get startDate;
  @override
  @JsonKey(name: 'end_date')
  DateTime? get endDate;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of VideoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VideoRequestImplCopyWith<_$VideoRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
