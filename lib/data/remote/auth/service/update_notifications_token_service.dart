import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';
import 'package:device_info_plus/device_info_plus.dart';

class UpdateNotificationsTokenService extends BaseService {
  Future<ApiResponse> updateToken() async {
    String? apnsToken;
    if(Platform.isIOS) {
      apnsToken = await FirebaseMessaging.instance.getAPNSToken();
    } else if(Platform.isAndroid) {
      apnsToken = await FirebaseMessaging.instance.getToken();
    }
    NetworkRequest request = NetworkRequest(
        url: EndPoints.updateFCMToken,
        method: RequestMethod.post,
        headers: await authenticatedHeaders,
      data: {
          "token" : apnsToken,
          "platform": Platform.isIOS ? "ios" : "android",
          "device_id" : await getDeviceId(),
      }
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}

Future<String?> getDeviceId() async {
  final deviceInfo = DeviceInfoPlugin();

  if (Platform.isAndroid) {
    final androidInfo = await deviceInfo.androidInfo;
    return androidInfo.id; // or androidInfo.androidId (deprecated in API 29+)
  } else if (Platform.isIOS) {
    final iosInfo = await deviceInfo.iosInfo;
    return iosInfo.identifierForVendor; // Unique per app vendor
  }
  return null;
}