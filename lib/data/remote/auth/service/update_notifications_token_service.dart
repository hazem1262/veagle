import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/base_service.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';
import 'package:platform_device_id/platform_device_id.dart';

class UpdateNotificationsTokenService extends BaseService {
  Future<ApiResponse> updateToken() async {
    final apnsToken = await FirebaseMessaging.instance.getAPNSToken();
    NetworkRequest request = NetworkRequest(
        url: EndPoints.updateFCMToken,
        method: RequestMethod.post,
        headers: await authenticatedHeaders,
      data: {
          "token" : apnsToken,
          "platform": Platform.isIOS ? "ios" : "android",
          "device_id" : await PlatformDeviceId.getDeviceId,
      }
    );

    ApiResponse response = await networkManager.perform(request: request);

    return response;
  }
}