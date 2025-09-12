import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class NotificationsEmptyScreen extends StatelessWidget {
  const NotificationsEmptyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: const BoxDecoration(
              color: AppColors.onIsland,
              shape: BoxShape.circle
          ),
          child: Center(
            child: SvgPicture.asset(
              AppImages.notifications,
              colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
              width: 24,
              height: 24,
            ),
          ),
        ),
        const SizedBox(height: 24,),
        Text(LocaleKeys.notificationsEmptyMsg1.tr(), style: dmSansMedium(color: AppColors.textSecondary, fontSize: 17),),
        const SizedBox(height: 8,),
        Text(
          LocaleKeys.notificationsEmptyMsg2.tr(),
          style: dmSansRegular(color: AppColors.textTertiary, fontSize: 14),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
