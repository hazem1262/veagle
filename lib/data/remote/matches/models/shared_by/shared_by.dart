import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_by.freezed.dart';
part 'shared_by.g.dart';

@freezed
class SharedBy with _$SharedBy {
  const factory SharedBy({
    required int id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'uuid') String? uuid,
    @JsonKey(name: 'photo') String? photo,
  }) = _SharedBy;

  factory SharedBy.fromJson(Map<String, dynamic> json) =>
      _$SharedByFromJson(json);
}
