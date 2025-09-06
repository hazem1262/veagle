import 'package:veagle/data/utils/network_manager.dart';
import 'package:veagle/di/service_locator.dart';

class BaseService {
  final NetworkManager networkManager = getIt.get<NetworkManager>();
}