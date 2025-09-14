import 'package:flutter/material.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_circular_loading.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';

class VeagleOutlinedButton extends StatelessWidget {
  const VeagleOutlinedButton({
    super.key,
    this.onPressed,
    this.child,
    this.width,
    this.backgroundColor = Colors.transparent,
    this.foregroundColor = Colors.white,
    this.height = buttonHeight,
    this.isLoading = false
  });

  final VoidCallback? onPressed;
  final Widget? child;
  final Color? backgroundColor;
  final Color foregroundColor;
  final double? height;
  final bool isLoading;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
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
        child: isLoading ? const SizedBox(
          height: 20,
          width: 20,
          child: VeagleCircularLoading(
            color: Colors.white,
          ),
        ) :  child,
      ),
    );
  }
}
