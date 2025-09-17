import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/state/main_state.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/translations/translations.dart';
import 'package:veagle/utils/ui/components/veagle_check_button.dart';
import 'package:veagle/utils/ui/components/veagle_solid_button.dart';
import 'package:veagle/utils/ui/shared_widgets/bottom_sheet_decorator.dart';

Future<void> showSelectLanguageBottomSheet({required Function(String) onActionDone}) {
  return showModalBottomSheet(
    context: appRouter.navigatorKey.currentContext!,
    backgroundColor: AppColors.island,
    isScrollControlled: true,
    builder: (context) => LanguageBottomSheetContent(
      onActionDone: onActionDone,
    ),
  );
}

class LanguageBottomSheetContent extends StatefulWidget {
  const LanguageBottomSheetContent({super.key, required this.onActionDone});
  final Function(String) onActionDone;
  @override
  State<LanguageBottomSheetContent> createState() => _LanguageBottomSheetContentState();
}

class _LanguageBottomSheetContentState extends State<LanguageBottomSheetContent> {
  Locale? selectedLocale;

  @override
  void initState() {
    super.initState();
    Future(() {
      setState(() {
        selectedLocale = context.locale;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Column(
        children: [
          const SizedBox(height: 8,),
          const BottomSheetDecorator(),
          const SizedBox(height: 16,),
          Text(LocaleKeys.selectLanguage.tr(), style: dmSansMedium(color: Colors.white, fontSize: 17),),
          const SizedBox(height: 12,),
          const Divider(color: AppColors.dividerLight,),
          const SizedBox(height: 16,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                VeagleCheckButton(
                  title: LocaleKeys.arabic.tr(),
                  onPressed: () {
                    setState(() {
                      selectedLocale = AppTranslations.arabicLocale;
                    });
                  },
                  isSelected: selectedLocale == AppTranslations.arabicLocale,
                ),
                VeagleCheckButton(
                  title: LocaleKeys.english.tr(),
                  onPressed: () {
                    setState(() {
                      selectedLocale = AppTranslations.englishLocale;
                    });
                  },
                  isSelected: selectedLocale == AppTranslations.englishLocale,
                ),
                const SizedBox(height: 40,),
                SizedBox(
                  width: double.infinity,
                  child: VeagleSolidButton(
                    title: LocaleKeys.apply.tr(),
                    onPressed: () async {
                      if (selectedLocale != null && selectedLocale != context.locale) {
                        widget.onActionDone(selectedLocale!.languageCode);
                        await context.setLocale(selectedLocale!);
                        appRouter.replace(MainRoute(initialRouteIndex: MainPageTabs.profile, key: UniqueKey()));
                      }
                      appRouter.maybePop();
                    },
                  ),
                ),
                const SizedBox(height: 40,),
                SizedBox(height: MediaQuery.of(context).padding.bottom,)
              ],
            ),
          )
        ],
      ),
    );
  }
}
