import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:veagle/presentation/shared/video_content/video_content_args/video_content_args.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/utils.dart';

@RoutePage()
class VideoContentScreen extends StatefulWidget {
  const VideoContentScreen({super.key, required this.videoContentArgs});

  final VideoContentArgs videoContentArgs;

  @override
  State<VideoContentScreen> createState() => _VideoContentScreenState();
}

class _VideoContentScreenState extends State<VideoContentScreen> {

  late final player = Player();
  late final _controller = VideoController(player);
  var _hasError = false;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await player.open(
        Media(widget.videoContentArgs.videoUrl,),
      );
    });

    player.stream.error.listen((e) {
      setState(() {
        _hasError = true;
      });
      debugPrint('media_kit error: $e');
    });
    player.stream.log.listen((e) => debugPrint('media_kit log: $e'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.globe,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: MediaQuery.of(context).padding.top,),
          IconButton(
            padding: EdgeInsets.zero,
            icon: Transform.rotate(
              angle: isArabic ? 3.14 : 0,
              child: SvgPicture.asset(AppImages.arrowLeft)
            ),
            onPressed: () {
              appRouter.maybePop();
            },
          ),
          Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Video(
                    controller: _controller,
                    aspectRatio: 16 / 9,
                    fill: AppColors.globe,
                  ),
                ),
              )
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    // Lock to portrait only
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown, // optional (for upside-down)
    ]);

    player.dispose();
    super.dispose();
  }
}
