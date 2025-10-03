import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/matches/models/match/match.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/library/widget/select_player_bottom_sheet.dart';
import 'package:veagle/presentation/shared/video_content/video_content_args/video_content_args.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/date/date_utils.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_image.dart';
import 'package:veagle/utils/utils.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.match
  });

  final Match match;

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
            child: VeagleImage(
              imageUrl: match.thumbnailPath??'',
              width: double.infinity,
              height: cardHeight,
              fit: BoxFit.cover,
              placeHolderImage: AppImages.matchPlaceholder,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Transform.rotate(
              angle: isArabic ? 3.14 : 0,
              child: Image.asset(
                AppImages.videoCardOverlay,
                width: MediaQuery.of(context).size.width,
                height: cardHeight,
                fit: BoxFit.cover,
              ),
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
                  localized(englishValue: match.court?.nameEn ?? '', arabicValue: match.court?.nameAr ?? ''),
                  style: dmSansMedium(color: Colors.white, fontSize: 17),
                ),
                const SizedBox(height: 8,),
                if(match.startDate != null) Text(formatDate(match.startDate!, format: DateHelper.yyyymmmDDHHMMA), style: dmSansRegular(color: AppColors.textSecondary, fontSize: 12),),
                const SizedBox(height: 8,),
                GestureDetector(
                  onTap: () {
                    showSelectFriendsBottomSheet(matchId: match.id);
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
                if(match.videoPath != null) {
                  appRouter.navigate(VideoContentRoute(
                    videoContentArgs: VideoContentArgs(
                      videoUrl: match.videoPath!,
                      id: match.id,
                      court: match.court,
                      startDate: match.startDate
                    ),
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
}

const double cardHeight = 140;