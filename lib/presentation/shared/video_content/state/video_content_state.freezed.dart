// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_content_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$VideoContentState {
  List<ReportReason> get reasons => throw _privateConstructorUsedError;
  ReportReason? get selectedReason => throw _privateConstructorUsedError;
  bool get isReportLoading => throw _privateConstructorUsedError;

  /// Create a copy of VideoContentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VideoContentStateCopyWith<VideoContentState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoContentStateCopyWith<$Res> {
  factory $VideoContentStateCopyWith(
    VideoContentState value,
    $Res Function(VideoContentState) then,
  ) = _$VideoContentStateCopyWithImpl<$Res, VideoContentState>;
  @useResult
  $Res call({
    List<ReportReason> reasons,
    ReportReason? selectedReason,
    bool isReportLoading,
  });

  $ReportReasonCopyWith<$Res>? get selectedReason;
}

/// @nodoc
class _$VideoContentStateCopyWithImpl<$Res, $Val extends VideoContentState>
    implements $VideoContentStateCopyWith<$Res> {
  _$VideoContentStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VideoContentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reasons = null,
    Object? selectedReason = freezed,
    Object? isReportLoading = null,
  }) {
    return _then(
      _value.copyWith(
            reasons: null == reasons
                ? _value.reasons
                : reasons // ignore: cast_nullable_to_non_nullable
                      as List<ReportReason>,
            selectedReason: freezed == selectedReason
                ? _value.selectedReason
                : selectedReason // ignore: cast_nullable_to_non_nullable
                      as ReportReason?,
            isReportLoading: null == isReportLoading
                ? _value.isReportLoading
                : isReportLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of VideoContentState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReportReasonCopyWith<$Res>? get selectedReason {
    if (_value.selectedReason == null) {
      return null;
    }

    return $ReportReasonCopyWith<$Res>(_value.selectedReason!, (value) {
      return _then(_value.copyWith(selectedReason: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$VideoContentStateImplCopyWith<$Res>
    implements $VideoContentStateCopyWith<$Res> {
  factory _$$VideoContentStateImplCopyWith(
    _$VideoContentStateImpl value,
    $Res Function(_$VideoContentStateImpl) then,
  ) = __$$VideoContentStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<ReportReason> reasons,
    ReportReason? selectedReason,
    bool isReportLoading,
  });

  @override
  $ReportReasonCopyWith<$Res>? get selectedReason;
}

/// @nodoc
class __$$VideoContentStateImplCopyWithImpl<$Res>
    extends _$VideoContentStateCopyWithImpl<$Res, _$VideoContentStateImpl>
    implements _$$VideoContentStateImplCopyWith<$Res> {
  __$$VideoContentStateImplCopyWithImpl(
    _$VideoContentStateImpl _value,
    $Res Function(_$VideoContentStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoContentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reasons = null,
    Object? selectedReason = freezed,
    Object? isReportLoading = null,
  }) {
    return _then(
      _$VideoContentStateImpl(
        reasons: null == reasons
            ? _value._reasons
            : reasons // ignore: cast_nullable_to_non_nullable
                  as List<ReportReason>,
        selectedReason: freezed == selectedReason
            ? _value.selectedReason
            : selectedReason // ignore: cast_nullable_to_non_nullable
                  as ReportReason?,
        isReportLoading: null == isReportLoading
            ? _value.isReportLoading
            : isReportLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$VideoContentStateImpl implements _VideoContentState {
  const _$VideoContentStateImpl({
    final List<ReportReason> reasons = const [],
    this.selectedReason = null,
    this.isReportLoading = false,
  }) : _reasons = reasons;

  final List<ReportReason> _reasons;
  @override
  @JsonKey()
  List<ReportReason> get reasons {
    if (_reasons is EqualUnmodifiableListView) return _reasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reasons);
  }

  @override
  @JsonKey()
  final ReportReason? selectedReason;
  @override
  @JsonKey()
  final bool isReportLoading;

  @override
  String toString() {
    return 'VideoContentState(reasons: $reasons, selectedReason: $selectedReason, isReportLoading: $isReportLoading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoContentStateImpl &&
            const DeepCollectionEquality().equals(other._reasons, _reasons) &&
            (identical(other.selectedReason, selectedReason) ||
                other.selectedReason == selectedReason) &&
            (identical(other.isReportLoading, isReportLoading) ||
                other.isReportLoading == isReportLoading));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_reasons),
    selectedReason,
    isReportLoading,
  );

  /// Create a copy of VideoContentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoContentStateImplCopyWith<_$VideoContentStateImpl> get copyWith =>
      __$$VideoContentStateImplCopyWithImpl<_$VideoContentStateImpl>(
        this,
        _$identity,
      );
}

abstract class _VideoContentState implements VideoContentState {
  const factory _VideoContentState({
    final List<ReportReason> reasons,
    final ReportReason? selectedReason,
    final bool isReportLoading,
  }) = _$VideoContentStateImpl;

  @override
  List<ReportReason> get reasons;
  @override
  ReportReason? get selectedReason;
  @override
  bool get isReportLoading;

  /// Create a copy of VideoContentState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VideoContentStateImplCopyWith<_$VideoContentStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
