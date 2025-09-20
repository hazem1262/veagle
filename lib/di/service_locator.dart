import 'package:get_it/get_it.dart';
import 'package:veagle/data/local/shared_prefs_manager.dart';
import 'package:veagle/data/remote/auth/auth_repository.dart';
import 'package:veagle/data/remote/auth/i_auth_repository.dart';
import 'package:veagle/data/remote/friends/friends_repository.dart';
import 'package:veagle/data/remote/friends/i_friends_repository.dart';
import 'package:veagle/data/remote/matches/i_matches_repository.dart';
import 'package:veagle/data/remote/matches/matches_repository.dart';
import 'package:veagle/data/remote/notifications/i_notifications_repository.dart';
import 'package:veagle/data/remote/notifications/notifications_repository.dart';
import 'package:veagle/data/utils/network_manager.dart';
import 'package:veagle/utils/chat/chat_sdk_contract.dart' show ChatSdkContract;
import 'package:veagle/utils/chat/get_stream_sdk.dart' show GetStreamSdk;

final getIt = GetIt.instance;

class ServiceLocator {
  static init() {
    getIt.registerLazySingleton<NetworkManager>(() => NetworkManager());
    getIt.registerLazySingleton<IAuthRepository>(() => AuthRepository());
    getIt.registerLazySingleton<IFriendsRepository>(() => FriendsRepository());
    getIt.registerLazySingleton<INotificationsRepository>(() => NotificationsRepository());
    getIt.registerLazySingleton<IMatchesRepository>(() => MatchesRepository());
    getIt.registerLazySingleton<SharedPrefsManager>(() => SharedPrefsManager()..init());
    getIt.registerLazySingleton<ChatSdkContract>(() => GetStreamSdk());
  }
}