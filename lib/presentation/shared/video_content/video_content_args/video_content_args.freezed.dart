// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_content_args.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

VideoContentArgs _$VideoContentArgsFromJson(Map<String, dynamic> json) {
  return _VideoContentArgs.fromJson(json);
}

/// @nodoc
mixin _$VideoContentArgs {
  String get videoUrl => throw _privateConstructorUsedError;
  int? get id => throw _privateConstructorUsedError;
  Court? get court => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  SharedBy? get sharedBy => throw _privateConstructorUsedError;

  /// Serializes this VideoContentArgs to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VideoContentArgs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VideoContentArgsCopyWith<VideoContentArgs> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoContentArgsCopyWith<$Res> {
  factory $VideoContentArgsCopyWith(
    VideoContentArgs value,
    $Res Function(VideoContentArgs) then,
  ) = _$VideoContentArgsCopyWithImpl<$Res, VideoContentArgs>;
  @useResult
  $Res call({
    String videoUrl,
    int? id,
    Court? court,
    DateTime? startDate,
    SharedBy? sharedBy,
  });

  $CourtCopyWith<$Res>? get court;
  $SharedByCopyWith<$Res>? get sharedBy;
}

/// @nodoc
class _$VideoContentArgsCopyWithImpl<$Res, $Val extends VideoContentArgs>
    implements $VideoContentArgsCopyWith<$Res> {
  _$VideoContentArgsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VideoContentArgs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videoUrl = null,
    Object? id = freezed,
    Object? court = freezed,
    Object? startDate = freezed,
    Object? sharedBy = freezed,
  }) {
    return _then(
      _value.copyWith(
            videoUrl: null == videoUrl
                ? _value.videoUrl
                : videoUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            court: freezed == court
                ? _value.court
                : court // ignore: cast_nullable_to_non_nullable
                      as Court?,
            startDate: freezed == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            sharedBy: freezed == sharedBy
                ? _value.sharedBy
                : sharedBy // ignore: cast_nullable_to_non_nullable
                      as SharedBy?,
          )
          as $Val,
    );
  }

  /// Create a copy of VideoContentArgs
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

  /// Create a copy of VideoContentArgs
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
abstract class _$$VideoContentArgsImplCopyWith<$Res>
    implements $VideoContentArgsCopyWith<$Res> {
  factory _$$VideoContentArgsImplCopyWith(
    _$VideoContentArgsImpl value,
    $Res Function(_$VideoContentArgsImpl) then,
  ) = __$$VideoContentArgsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String videoUrl,
    int? id,
    Court? court,
    DateTime? startDate,
    SharedBy? sharedBy,
  });

  @override
  $CourtCopyWith<$Res>? get court;
  @override
  $SharedByCopyWith<$Res>? get sharedBy;
}

/// @nodoc
class __$$VideoContentArgsImplCopyWithImpl<$Res>
    extends _$VideoContentArgsCopyWithImpl<$Res, _$VideoContentArgsImpl>
    implements _$$VideoContentArgsImplCopyWith<$Res> {
  __$$VideoContentArgsImplCopyWithImpl(
    _$VideoContentArgsImpl _value,
    $Res Function(_$VideoContentArgsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoContentArgs
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videoUrl = null,
    Object? id = freezed,
    Object? court = freezed,
    Object? startDate = freezed,
    Object? sharedBy = freezed,
  }) {
    return _then(
      _$VideoContentArgsImpl(
        videoUrl: null == videoUrl
            ? _value.videoUrl
            : videoUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        court: freezed == court
            ? _value.court
            : court // ignore: cast_nullable_to_non_nullable
                  as Court?,
        startDate: freezed == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        sharedBy: freezed == sharedBy
            ? _value.sharedBy
            : sharedBy // ignore: cast_nullable_to_non_nullable
                  as SharedBy?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VideoContentArgsImpl implements _VideoContentArgs {
  const _$VideoContentArgsImpl({
    required this.videoUrl,
    this.id,
    this.court,
    this.startDate,
    this.sharedBy,
  });

  factory _$VideoContentArgsImpl.fromJson(Map<String, dynamic> json) =>
      _$$VideoContentArgsImplFromJson(json);

  @override
  final String videoUrl;
  @override
  final int? id;
  @override
  final Court? court;
  @override
  final DateTime? startDate;
  @override
  final SharedBy? sharedBy;

  @override
  String toString() {
    return 'VideoContentArgs(videoUrl: $videoUrl, id: $id, court: $court, startDate: $startDate, sharedBy: $sharedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoContentArgsImpl &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.court, court) || other.court == court) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.sharedBy, sharedBy) ||
                other.sharedBy == sharedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, videoUrl, id, court, startDate, sharedBy);

  /// Create a copy of VideoContentArgs
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoContentArgsImplCopyWith<_$VideoContentArgsImpl> get copyWith =>
      __$$VideoContentArgsImplCopyWithImpl<_$VideoContentArgsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$VideoContentArgsImplToJson(this);
  }
}

abstract class _VideoContentArgs implements VideoContentArgs {
  const factory _VideoContentArgs({
    required final String videoUrl,
    final int? id,
    final Court? court,
    final DateTime? startDate,
    final SharedBy? sharedBy,
  }) = _$VideoContentArgsImpl;

  factory _VideoContentArgs.fromJson(Map<String, dynamic> json) =
      _$VideoContentArgsImpl.fromJson;

  @override
  String get videoUrl;
  @override
  int? get id;
  @override
  Court? get court;
  @override
  DateTime? get startDate;
  @override
  SharedBy? get sharedBy;

  /// Create a copy of VideoContentArgs
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VideoContentArgsImplCopyWith<_$VideoContentArgsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
