import 'package:veagle/data/remote/matches/models/report_reason/report_reason.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class ReportVideoService extends BaseService {
  Future<ApiResponse> getReportReasons() async {

    NetworkRequest request = NetworkRequest(
        url: EndPoints.reportVideoReasons,
        method: RequestMethod.get,
        headers: await authenticatedHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);
    if(response.data != null) {
      List<ReportReason> reasons = (response.data as List).map((e) => ReportReason.fromJson(e)).toList();
      response = response.copyWith(data: reasons);
    }
    return response;
  }

  Future<ApiResponse> reportVideo({
    required int matchId,
    required String reason,
  }) async {

    NetworkRequest request = NetworkRequest(
        url: '$EndPoints.reportVideo',
        method: RequestMethod.post,
        data: {
          'video_request_id': matchId,
          'reason': reason,
          'additional_details': ''
        },
        headers: await authenticatedHeaders
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}