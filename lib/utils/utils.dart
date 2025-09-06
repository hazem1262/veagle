import 'package:url_launcher/url_launcher.dart';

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
