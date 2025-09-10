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
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _Match;

  factory Match.fromJson(Map<String, dynamic> json) => _$MatchFromJson(json);

}
