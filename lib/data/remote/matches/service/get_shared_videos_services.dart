import 'package:veagle/data/remote/matches/models/shared_match/shared_match.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';

class GetSharedVideosService extends BaseService {
  Future<ApiResponse> getSharedWithMeMatches({required int page,}) async {
    NetworkRequest request = NetworkRequest(
      url: EndPoints.sharedWithMeMatches,
      method: RequestMethod.get,
      headers: await authenticatedHeaders,
      queryParams: {
        'page': page.toString(),
      },
    );

    ApiResponse response = await networkManager.perform(request: request);

    if (response.data != null) {
      List<SharedMatch> matches = (response.data as List).map((e) => SharedMatch.fromJson(e)).toList();
      final parsedResponse = response.copyWith(data: matches);
      return parsedResponse;
    }

    return response;
  }
}