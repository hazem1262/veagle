import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/data/remote/matches/models/shared_match/shared_match.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/date/date_utils.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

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
            videoUrl: "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"/*widget.match.videoPath!*/,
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
                    child: Image.network(
                      "https://polinas-potent-potions.myshopify.com/cdn/shop/files/science-beakers-blue-light-new.jpg",
                      width: MediaQuery.of(context).size.width * .3,
                      height: sharedCardHeight,
                      fit: BoxFit.cover,
                    ),
                  ),
                  if(match.videoRequest?.startDate != null && match.videoRequest?.endDate != null)
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                            LocaleKeys.minutes.tr(args: [match.videoRequest!.endDate!.difference(match.videoRequest!.startDate!).inMinutes.toString()]),
                            style: dmSansBold(color: Colors.white, fontSize: 14)
                        ),
                      ),
                    )

                ],
              ),
            ),
            Expanded(
              child: Padding(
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
                        Text(LocaleKeys.court.tr(), style: dmSansRegular(color: AppColors.accentPrimary, fontSize: 12),),
                        const Spacer(),
                        buildImageOrPlaceholder(imageUrl: match.sharedBy?.photo, size: 36),
                        const SizedBox(width: 8,),
                        Text(match.sharedBy?.name ??'', style: dmSansBold(color: Colors.white, fontSize: 17),),
                      ],
                    ),
                    // const SizedBox(height: 6,),
                    Text(
                      localized(englishValue: match.videoRequest?.court?.nameEn ?? '', arabicValue: match.videoRequest?.court?.nameAr ?? ''),
                      style: dmSansBold(color: Colors.white, fontSize: 18),
                    ),
                    const SizedBox(height: 12,),
                    if(match.videoRequest?.startDate != null)  Text(formatDate(match.videoRequest!.startDate!, format: DateHelper.yyyymmmDDHHMMA), style: dmSansRegular(color: AppColors.philippineGray, fontSize: 14),),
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

const double sharedCardHeight = 120;