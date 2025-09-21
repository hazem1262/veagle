import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:veagle/utils/app_initialization.dart';
import 'package:veagle/utils/logging/provider_logger.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/translations/translations.dart';

void main() async {
  await AppInitialization.initializeApp();

  // Lock to portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // optional (for upside-down)
  ]);

  runApp(
      ProviderScope(
        observers: [ProviderLogger()],
        child: EasyLocalization(
          path: 'assets/translations',
          supportedLocales: AppTranslations.localeList,
          fallbackLocale: AppTranslations.fallbackLocale,
          useOnlyLangCode: true,
          child: const MyApp()
        ),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return StreamChatTheme(
      data: StreamChatThemeData.dark(),
      child: MaterialApp.router(
        title: 'Veagle',
        routerDelegate: appRouter.delegate(),
        routeInformationParser: appRouter.defaultRouteParser(),
        locale: context.locale,
        supportedLocales: context.supportedLocales,
        localizationsDelegates: context.localizationDelegates,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
