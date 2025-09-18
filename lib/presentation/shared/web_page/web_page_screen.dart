import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/utils.dart';
import 'package:webview_flutter/webview_flutter.dart';

@RoutePage()
class WebPageScreen extends StatefulWidget {
  const WebPageScreen({
    super.key,
    required this.title,
    required this.url
  });

  final String title;
  final Uri url;

  @override
  State<WebPageScreen> createState() => _WebPageScreenState();
}

class _WebPageScreenState extends State<WebPageScreen> {
  late final WebViewController _controller;
  int _progress = 0;


  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.transparent)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            setState(() => _progress = progress);
          },
          onPageStarted: (_) {
            setState(() => _progress = 0);
          },
          onPageFinished: (_) {
            setState(() => _progress = 100);
          },
          onNavigationRequest: (request) {
            // Allow all in-page navigations; customize if you want to block/whitelist.
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(widget.url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.globe,
      appBar: AppBar(
        backgroundColor: AppColors.globe,
        title: Text(widget.title, style: dmSansMedium(color: Colors.white, fontSize: 17),),
        leading: IconButton(
          padding: EdgeInsets.zero,
          icon: Transform.rotate(
            angle: isArabic ? 3.14 : 0,
            child: SvgPicture.asset(AppImages.arrowLeft)
          ),
          onPressed: () {
            appRouter.maybePop();
          },
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: _progress < 100
              ? LinearProgressIndicator(value: _progress / 100)
              : const SizedBox(height: 2),
        ),
      ),
      body: SafeArea(
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}
