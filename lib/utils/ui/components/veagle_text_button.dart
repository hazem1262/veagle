import 'package:flutter/material.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';

class VeagleTextButton extends StatelessWidget {
  const VeagleTextButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style
  });

  final VoidCallback? onPressed;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(text, style: style ?? dmSansRegular(color: AppColors.textTertiary, fontSize: 14),)
    );
  }
}
