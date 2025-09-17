import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/extensions/string_extensions.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class PhoneSuffix extends StatelessWidget {
  const PhoneSuffix({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(width: 12,),
        SvgPicture.asset(AppImages.saLogo),
        const SizedBox(width: 6,),
        Text(saSuffix, style: dmSansMedium(color: Colors.white, fontSize: 17),),
        const SizedBox(width: 6,),
        SvgPicture.asset(AppImages.indicatorArrowDown),
        const SizedBox(width: 14,),
        Container(
          width: 1,
          height: 32,
          color: AppColors.onIslandHover,
        ),
        const SizedBox(width: 12,),
      ],
    );
  }
}

