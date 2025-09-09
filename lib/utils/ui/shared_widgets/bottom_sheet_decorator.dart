import 'package:flutter/material.dart';
import 'package:veagle/utils/theme/app_colors.dart';

class BottomSheetDecorator extends StatelessWidget {
  const BottomSheetDecorator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16.0),
      width: 35.0,
      height: 5.0,
      decoration: BoxDecoration(
          color: AppColors.onIslandHover,
          borderRadius: BorderRadius.circular(40.0)
      ),
    );
  }
}