import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class VeagleCheckButton extends StatelessWidget {
  const VeagleCheckButton({
    super.key,
    required this.title,
    required this.isSelected,
    this.onPressed,
  });

  final bool isSelected;
  final VoidCallback? onPressed;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? AppColors.buttonTertiary : AppColors.island,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      onPressed: () {
        if(!isSelected) {
          onPressed?.call();
        }
      },
      child: Row(
        children: [
          Text(
            title,
            style: dmSansRegular(color: Colors.white, fontSize: 17),
          ),
          const Spacer(),
          if (isSelected)
            SvgPicture.asset(AppImages.done),
        ],
      ),
    );
  }
}
