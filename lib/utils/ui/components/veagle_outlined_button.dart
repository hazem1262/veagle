import 'package:flutter/material.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';

class VeagleOutlinedButton extends StatelessWidget {
  const VeagleOutlinedButton({
    super.key,
    this.onPressed,
    this.child,
    this.backgroundColor = Colors.transparent,
    this.foregroundColor = Colors.white,
    this.height = buttonHeight
  });

  final VoidCallback? onPressed;
  final Widget? child;
  final Color? backgroundColor;
  final Color foregroundColor;
  final double? height;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          textStyle: dmSansMedium(color: foregroundColor, fontSize: 17),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: const BorderSide(color: Colors.white, width: 2),
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
        ),
        child: child,
      ),
    );
  }
}
