import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:veagle/data/remote/matches/models/report_reason/report_reason.dart';

part 'video_content_state.freezed.dart';

@freezed
class VideoContentState with _$VideoContentState {
  const factory VideoContentState({
    @Default([]) List<ReportReason> reasons,
    @Default(null) ReportReason? selectedReason,
    @Default(false) bool isReportLoading,
}) = _VideoContentState;

}
