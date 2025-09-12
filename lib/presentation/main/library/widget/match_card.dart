import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/matches/models/match/match.dart';
import 'package:get_thumbnail_video/index.dart';
import 'package:get_thumbnail_video/video_thumbnail.dart';
import 'package:path_provider/path_provider.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/library/widget/select_player_bottom_sheet.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/date/date_utils.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class MatchCard extends StatefulWidget {
  const MatchCard({
    super.key,
    required this.match
  });

  final Match match;

  @override
  State<MatchCard> createState() => _MatchCardState();
}

class _MatchCardState extends State<MatchCard> {

  XFile? thumbnailFile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: cardHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16)
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
                "https://polinas-potent-potions.myshopify.com/cdn/shop/files/science-beakers-blue-light-new.jpg",
              width: double.infinity,
              height: cardHeight,
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              AppImages.videoCardOverlay,
              width: MediaQuery.of(context).size.width,
              height: cardHeight,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      AppImages.flag,
                      width: 12,
                      height: 12,
                    ),
                    const SizedBox(width: 8),
                    Text(LocaleKeys.court.tr(), style: dmSansRegular(color: AppColors.accentPrimary, fontSize: 12),)
                  ],
                ),
                const SizedBox(height: 4,),
                Text(
                  localized(englishValue: widget.match.court?.nameEn ?? '', arabicValue: widget.match.court?.nameAr ?? ''),
                  style: dmSansMedium(color: Colors.white, fontSize: 17),
                ),
                const SizedBox(height: 8,),
                if(widget.match.startDate != null) Text(formatDate(widget.match.startDate!), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 12),),
                const SizedBox(height: 8,),
                GestureDetector(
                  onTap: () {
                    showSelectFriendsBottomSheet(matchId: widget.match.id);
                    // Share match video
                    // Share.shareFiles([widget.match.videoPath!], text: 'Check out this match!');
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
                )
              ],
            ),
          ),

          Center(
            child: GestureDetector(
              onTap: () {
                if(widget.match.videoPath != null) {
                  appRouter.navigate(VideoContentRoute(
                    videoUrl: "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"/*widget.match.videoPath!*/,
                  ));
                }
              },
              child: SvgPicture.asset(
                AppImages.playBtn,
                width: 36,
                height: 36,
              ),
            ),
          )

        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    // getThumbnail();
  }

  void getThumbnail() async {
    if(widget.match.videoPath == null) return;
    XFile thumbnailFile = await VideoThumbnail.thumbnailFile(
      video: /*widget.match.videoPath!*/ "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: ImageFormat.WEBP,
      maxWidth: MediaQuery.of(context).size.width.toInt(),
      maxHeight: cardHeight.toInt(),
      quality: 75,
    );
    setState(() {
      this.thumbnailFile = thumbnailFile;
    });
  }
}

const double cardHeight = 140;