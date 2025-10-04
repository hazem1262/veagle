import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/library/widget/select_player_bottom_sheet.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/presentation/shared/video_content/state/video_content_state.dart';
import 'package:veagle/presentation/shared/video_content/video_content_args/video_content_args.dart';
import 'package:veagle/presentation/shared/video_content/video_content_viewmodel.dart';
import 'package:veagle/presentation/shared/video_content/widget/report_video_bottom_sheet.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/date/date_utils.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';
import 'package:veagle/utils/utils.dart';

@RoutePage()
class VideoContentScreen extends ConsumerStatefulWidget {
  const VideoContentScreen({super.key, required this.videoContentArgs});

  final VideoContentArgs videoContentArgs;

  @override
  ConsumerState<VideoContentScreen> createState() => _VideoContentScreenState();
}

class _VideoContentScreenState extends ConsumerState<VideoContentScreen> {

  late final player = Player();
  late final _controller = VideoController(player);

  late VideoContentViewModel viewModel;


  @override
  void initState() {
    super.initState();
    viewModel = ref.read(matchContentViewModelProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await player.open(
        Media(widget.videoContentArgs.videoUrl,),
      );
    });

    player.stream.error.listen((e) {
      debugPrint('media_kit error: $e');
    });
    player.stream.log.listen((e) => debugPrint('media_kit log: $e'));
  }

  @override
  Widget build(BuildContext context) {
    VideoContentState state = ref.watch(matchContentViewModelProvider);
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
          SizedBox(
            height: MediaQuery.of(context).size.height / 3,
            child: Video(
              controller: _controller,
              aspectRatio: 16 / 9,
              fill: AppColors.globe,
              onExitFullscreen: () async {
                // Lock to portrait only
                SystemChrome.setPreferredOrientations([
                  DeviceOrientation.portraitUp,
                  DeviceOrientation.portraitDown, // optional (for upside-down)
                ]);
              },
            ),
          ),
          const SizedBox(height: 16,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                    child: widget.videoContentArgs.court == null ? const SizedBox() : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localized(englishValue: widget.videoContentArgs.court?.nameEn ?? '', arabicValue: widget.videoContentArgs.court?.nameAr ?? ''),
                          style: dmSansBold(color: Colors.white, fontSize: 18),
                        ),
                        const SizedBox(height: 8,),
                        if(widget.videoContentArgs.startDate != null) Text(formatDate(widget.videoContentArgs.startDate!, format: DateHelper.yyyymmmDDHHMMA), style: dmSansRegular(color: AppColors.textTertiary, fontSize: 14),),
                      ],
                    )
                ),
                if(widget.videoContentArgs.id != null && widget.videoContentArgs.sharedBy == null) GestureDetector(
                  onTap: () {
                    showSelectFriendsBottomSheet(matchId: widget.videoContentArgs.id!);
                  },
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                        color: AppColors.indigoDye.withOpacity(.56),
                        borderRadius: BorderRadius.circular(12)
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppImages.share,
                        width: 16,
                        height: 16,
                      ),
                    ),
                  ),
                ),
                if(widget.videoContentArgs.sharedBy != null) Row(
                  children: [
                    buildImageOrPlaceholder(imageUrl: widget.videoContentArgs.sharedBy?.photo, size: 24),
                    const SizedBox(width: 8,),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 120),
                        child: Text(widget.videoContentArgs.sharedBy?.name ??'', style: dmSansRegular(color: Colors.white, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis,)
                    )
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: VeagleSolidButton(
              width: double.infinity,
              title: LocaleKeys.reportVideo.tr(),
              onPressed: () {
                showReportVideoBottomSheet(matchId: widget.videoContentArgs.id!);
              },
              backgroundColor: AppColors.onIsland,
              style: dmSansRegular(color: Colors.white, fontSize: 17),
              prefixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: SvgPicture.asset(AppImages.block2, colorFilter: const ColorFilter.mode(AppColors.deepCarminePink, BlendMode.srcIn), width: 20, height: 20,),
              ),
            ),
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
