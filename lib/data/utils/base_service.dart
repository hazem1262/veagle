import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/utils/network_manager.dart';
import 'package:veagle/di/service_locator.dart';

class BaseService {
  final NetworkManager networkManager = getIt.get<NetworkManager>();
  final SharedPrefsManager sharedPrefsManager = getIt.get<SharedPrefsManager>();

  Future<Map<String, String>> get authenticatedHeaders async {
    return {
      'Authorization': ' Bearer ${await sharedPrefsManager.getToken()}',
    };
  }

}