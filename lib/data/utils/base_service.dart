import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/utils/network_manager.dart';
import 'package:veagle/di/service_locator.dart';
import 'package:veagle/utils/utils.dart';

class BaseService {
  final NetworkManager networkManager = getIt.get<NetworkManager>();
  final SharedPrefsManager sharedPrefsManager = getIt.get<SharedPrefsManager>();

  Map<String, String> get baseHeaders {
    return {
      'Accept-Language': isArabic ? 'ar' : 'en',
    };
  }

  Future<Map<String, String>> get authenticatedHeaders async {
    return {
      ...baseHeaders,
      'Authorization': ' Bearer ${await sharedPrefsManager.getToken()}',
    };
  }

}