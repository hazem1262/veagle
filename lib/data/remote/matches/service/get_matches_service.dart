import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';
import 'package:veagle/data/remote/matches/models/match/match.dart';

class GetMatchesService extends BaseService {
  Future<ApiResponse> getMyMatches({required int page, required int limit}) async {
    NetworkRequest request = NetworkRequest(
      url: EndPoints.myMatches,
      method: RequestMethod.get,
      headers: await authenticatedHeaders,
      queryParams: {
        'page': page.toString(),
        'limit': limit.toString(),
      },
    );

    ApiResponse response = await networkManager.perform(request: request);

    if (response.data != null) {
      List<Match> matches = (response.data as List).map((e) => Match.fromJson(e)).toList();
      final parsedResponse = response.copyWith(data: matches);
      return parsedResponse;
    }

    return response;
  }
}