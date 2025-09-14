import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/matches/models/shared_by/shared_by.dart';
import 'package:veagle/data/remote/matches/models/video_request/video_request.dart';

part 'shared_match.freezed.dart';
part 'shared_match.g.dart';

@freezed
class SharedMatch with _$SharedMatch {
  const factory SharedMatch({
    required int id,
    @JsonKey(name: 'video_request') VideoRequest? videoRequest,
    @JsonKey(name: 'shared_by') SharedBy? sharedBy,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _SharedMatch;

  factory SharedMatch.fromJson(Map<String, dynamic> json) =>
      _$SharedMatchFromJson(json);
}
