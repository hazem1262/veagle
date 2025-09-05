import 'package:flutter/material.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_circular_loading.dart';

class VeagleButton extends StatelessWidget {
  const VeagleButton({
    super.key,
    required this.title,
    this.child,
    this.onPressed,
    this.width,
    this.height,
    this.backgroundColor = Colors.white,
    this.forgroundColor,
    this.style,
    this.prefixIcon,
    this.padding,
    this.isLoading = false
  });

  final String title;
  final Widget? child;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final Color backgroundColor;
  final Color? forgroundColor;
  final TextStyle? style;
  final Widget? prefixIcon;
  final EdgeInsetsGeometry? padding;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Opacity(
        opacity: onPressed == null ? 0.5 : 1,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: padding,
            backgroundColor: backgroundColor,
            foregroundColor: forgroundColor,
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
                style: style ?? dmSansMedium(color: AppColors.textButtonDark, fontSize: 17),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
