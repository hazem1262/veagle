import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:easy_localization/easy_localization.dart';

/// Opens a given [url] in the external browser.
/// Example: openLink('https://flutter.dev');
Future<void> openLink({required String url}) async {
  final Uri uri = Uri.parse(url);

  if (await canLaunchUrl(uri)) {
    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // Forces external browser
    );
  } else {
    throw 'Could not launch $url';
  }
}

showErrorMsg({
  required String errorMsg,
  errorColor = Colors.red,
}) {
  Fluttertoast.showToast(
    msg: errorMsg,
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.TOP,
    timeInSecForIosWeb: 4,
    backgroundColor: errorColor,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

showSuccessMsg({required String message}) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.TOP,
    timeInSecForIosWeb: 4,
    backgroundColor: Colors.green,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

bool get isArabic {
  return appRouter.navigatorKey.currentContext?.locale.languageCode.toLowerCase().contains('ar') == true;
}