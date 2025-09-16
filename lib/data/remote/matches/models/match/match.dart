import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/matches/models/court/court.dart';

part 'match.freezed.dart';
part 'match.g.dart';

@freezed
class Match with _$Match {
  const factory Match({
    required int id,
    @JsonKey(name: 'court') Court? court,
    @JsonKey(name: 'combined_video_path') String? videoPath,
    @JsonKey(name: 'thumbnail_path') String? thumbnailPath,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'end_date') DateTime? endDate,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Match;

  factory Match.fromJson(Map<String, dynamic> json) => _$MatchFromJson(json);

}
