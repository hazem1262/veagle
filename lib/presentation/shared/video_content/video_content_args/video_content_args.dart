import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/matches/models/court/court.dart';
import 'package:veagle/data/remote/matches/models/shared_by/shared_by.dart';

part 'video_content_args.freezed.dart';
part 'video_content_args.g.dart';

@freezed
class VideoContentArgs with _$VideoContentArgs {
  const factory VideoContentArgs({
    required String videoUrl,
    int? id,
    Court? court,
    DateTime? startDate,
    SharedBy? sharedBy
}) = _VideoContentArgs;

  factory VideoContentArgs.fromJson(Map<String, dynamic> json) =>
      _$VideoContentArgsFromJson(json);
}
