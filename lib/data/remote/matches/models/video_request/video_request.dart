import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/matches/models/court/court.dart';

part 'video_request.freezed.dart';
part 'video_request.g.dart';

@freezed
class VideoRequest with _$VideoRequest {
  const factory VideoRequest({
    required int id,
    @JsonKey(name: 'court') Court? court,
    @JsonKey(name: 'combined_video_path') String? combinedVideoPath,
    @JsonKey(name: 'thumbnail_path') String? thumbnailPath,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'end_date') DateTime? endDate,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _VideoRequest;

  factory VideoRequest.fromJson(Map<String, dynamic> json) =>
      _$VideoRequestFromJson(json);
}
