import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/ui/components/veagle_text_field.dart';

class FriendsSearchRow extends StatelessWidget {
  const FriendsSearchRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 16),
        Expanded(child: VeagleTextField(
          fillColor: AppColors.island,
          hint: LocaleKeys.search.tr(),
          height: 48,
        )),
        const SizedBox(width: 12),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.buttonDisabled,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: SvgPicture.asset(
              AppImages.search2,
              colorFilter: const ColorFilter.mode(AppColors.iconsTertiary, BlendMode.srcIn),
              width: 16,
              height: 16,
            ),
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}
