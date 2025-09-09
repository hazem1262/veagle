import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class ProfileActionButton extends StatelessWidget {
  const ProfileActionButton({
    super.key,
    required this.icon,
    required this.title,
    required this.onClick,
    this.suffix
  });

  final String icon;
  final String title;
  final Function onClick;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        onClick();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
        child: Row(
          children: [
            SvgPicture.asset(icon),
            const SizedBox(width: 8,),
            Text(title, style: dmSansRegular(color: AppColors.textTertiary, fontSize: 17),),
            const Spacer(),
            if(suffix != null) suffix!,
            const SizedBox(width: 4,),
            const Icon(Icons.arrow_forward_ios, color: Colors.white,)
          ],
        ),
      ),
    );
  }
}
