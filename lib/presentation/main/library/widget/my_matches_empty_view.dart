import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class MyMatchesEmptyView extends StatelessWidget {
  const MyMatchesEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            AppImages.libraryEmptyView,
            height: 160,
            fit: BoxFit.fitHeight,
          ),
          const SizedBox(height: 24,),
          Text(LocaleKeys.libraryEmptyMessage1.tr(), style: dmSansMedium(color: AppColors.textSecondary, fontSize: 17), textAlign: TextAlign.center,),
          const SizedBox(height: 8,),
          Text(
            LocaleKeys.libraryEmptyMessage2.tr(),
            style: dmSansRegular(color: AppColors.textTertiary, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
