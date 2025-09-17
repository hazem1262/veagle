import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/utils.dart';

class VeagleAppBar extends StatelessWidget {
  const VeagleAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Row(
        children: [
          Transform.translate(
            offset: const Offset(-16, 0),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Transform.rotate(
                angle: isArabic ? 3.14 : 0, // Rotate 180 degrees to point left
                child: SvgPicture.asset(AppImages.arrowLeft)
              ),
              onPressed: () {
                appRouter.maybePop();
              },
            ),
          ),
        ],
      ),
    );
  }
}
