import 'package:flutter/material.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_circular_loading.dart';

class VeagleSolidButton extends StatelessWidget {
  const VeagleSolidButton({
    super.key,
    required this.title,
    this.child,
    this.onPressed,
    this.width,
    this.height = buttonHeight,
    this.backgroundColor = Colors.white,
    this.disabledBackgroundColor = AppColors.buttonDisabled,
    this.forgroundColor,
    this.style,
    this.prefixIcon,
    this.suffixIcon,
    this.padding,
    this.isLoading = false
  });

  final String title;
  final Widget? child;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final Color backgroundColor;
  final Color disabledBackgroundColor;
  final Color? forgroundColor;
  final TextStyle? style;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final EdgeInsetsGeometry? padding;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: padding,
          backgroundColor: backgroundColor,
          foregroundColor: forgroundColor,
          disabledBackgroundColor: disabledBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          )
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
          height: 20,
          width: 20,
          child: VeagleCircularLoading(
            color: Colors.white,
          ),
        )
            : child != null
            ? child!
            : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (prefixIcon != null) prefixIcon!,
            Text(
              title,
              style: style ?? dmSansMedium(color: onPressed == null ? Colors.white.withOpacity(.5) : AppColors.textButtonDark, fontSize: 17),
            ),
            if (suffixIcon != null) suffixIcon!,
          ],
        ),
      ),
    );
  }
}

const double buttonHeight = 56;