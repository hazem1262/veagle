import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/ui/components/veagle_outlined_button.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';

void showConfirmationDialog({
  required Widget icon,
  required String title,
  required String message,
  required String actionTitle,
  required VoidCallback onAction,
}) {
  showDialog(
      context: appRouter.navigatorKey.currentContext!,
      builder: (ctx) {
        return Dialog(
          backgroundColor: AppColors.island,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: icon,
                ),
              ),
              const SizedBox(height: 4,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(title, style: dmSansBold(color: Colors.white, fontSize: 18),),
              ),
              const SizedBox(height: 8,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(message, style: dmSansRegular(color: AppColors.philippineSilver, fontSize: 16),),
              ),
              const SizedBox(height: 32,),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 6),
                      child: VeagleOutlinedButton(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          child: Text(LocaleKeys.cancel.tr(), style: dmSansRegular(color: Colors.white, fontSize: 17),),
                        ),
                        onPressed: () {
                          appRouter.maybePop();
                        },
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6.0, right: 16),
                      child: VeagleSolidButton(
                        title: actionTitle,
                        onPressed: onAction,
                        backgroundColor: AppColors.statusDanger,
                        style: dmSansRegular(color: Colors.white, fontSize: 17),
                      ),
                    )
                  )
                ],
              ),
              const SizedBox(height: 16,),
            ],
          ),
        );
      }
  );
}