import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/matches/models/shared_match/shared_match.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/presentation/shared/video_content/video_content_args/video_content_args.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/date/date_utils.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_image.dart';

class SharedWithMeMatchCard extends StatelessWidget {
  const SharedWithMeMatchCard({
    super.key,
    required this.match
  });

  final SharedMatch match;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if(match.videoRequest?.combinedVideoPath != null) {
          appRouter.navigate(VideoContentRoute(
            videoContentArgs: VideoContentArgs(
              id: match.videoRequest!.id,
              videoUrl: match.videoRequest!.combinedVideoPath!,
              court: match.videoRequest!.court,
              sharedBy: match.sharedBy,
              startDate: match.videoRequest?.startDate
            ),
          ));
        }
      },
      child: Container(
        width: double.infinity,
        height: sharedCardHeight,
        decoration: BoxDecoration(
          color: AppColors.island,
          borderRadius: BorderRadius.circular(16)
        ),
        child: Row(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * .3,
              height: sharedCardHeight,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
                    child: VeagleImage(
                      imageUrl: match.videoRequest?.thumbnailPath??'',
                      width: MediaQuery.of(context).size.width * .3,
                      height: sharedCardHeight,
                      fit: BoxFit.cover,
                      placeHolderImage: AppImages.matchPlaceholder,
                    ),
                  ),
                  if(match.videoRequest?.startDate != null && match.videoRequest?.endDate != null)
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                            LocaleKeys.minutes.tr(args: [match.videoRequest!.endDate!.difference(match.videoRequest!.startDate!).inMinutes.toString()]),
                            style: dmSansRegular(color: Colors.white, fontSize: 12)
                        ),
                      ),
                    )
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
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
                        Text(LocaleKeys.court.tr(), style: dmSansRegular(color: AppColors.accentPrimary, fontSize: 12),),
                        const SizedBox(width: 36),
                        buildImageOrPlaceholder(imageUrl: match.sharedBy?.photo, size: 24),
                        const SizedBox(width: 8,),
                        Expanded(child: Text(match.sharedBy?.name ??'', style: dmSansRegular(color: Colors.white, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis,)),
                      ],
                    ),
                    // const SizedBox(height: 4,),
                    Text(
                      localized(englishValue: match.videoRequest?.court?.nameEn ?? '', arabicValue: match.videoRequest?.court?.nameAr ?? ''),
                      style: dmSansMedium(color: Colors.white, fontSize: 17),
                    ),
                    const SizedBox(height: 8,),
                    if(match.videoRequest?.startDate != null)  Text(formatDate(match.videoRequest!.startDate!, format: DateHelper.yyyymmmDDHHMMA), style: dmSansRegular(color: AppColors.philippineGray, fontSize: 12),),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const double sharedCardHeight = 100;