import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:veagle/data/remote/auth/models/user/user.dart';
import 'package:veagle/generated/locale_keys.g.dart';
import 'package:veagle/presentation/main/profile/profile_viewmodel.dart';
import 'package:veagle/presentation/main/profile/state/profile_state.dart';
import 'package:veagle/presentation/main/profile/widgets/camera_options_bottom_sheet.dart';
import 'package:veagle/presentation/main/profile/widgets/copy_button.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_action_button.dart';
import 'package:veagle/presentation/main/profile/widgets/profile_avatar.dart';
import 'package:veagle/presentation/main/profile/widgets/select_language_bottom_sheet.dart';
import 'package:veagle/utils/const/const.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/navigation/app_router/app_router.dart';
import 'package:veagle/utils/theme/app_colors.dart';
import 'package:veagle/utils/theme/app_theme.dart';
import 'package:veagle/utils/translations/translations.dart';
import 'package:veagle/utils/ui/components/veagle_text_button.dart';
import 'package:veagle/utils/ui/dialogs/confirmation_dialog.dart';
import 'package:veagle/utils/utils.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  late ProfileViewModel viewModel;


  @override
  void initState() {
    super.initState();
    viewModel = ref.read(profileViewModelProvider.notifier);
    Future(() {
      viewModel.getProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    ProfileState state = ref.watch(profileViewModelProvider);
    User? player = state.user;
    return ColoredBox(
      color: AppColors.island,
      child: Stack(
        children: [
          Image.asset(
            AppImages.profileBg,
            width: MediaQuery.of(context).size.width,
            height: 270,
            fit: BoxFit.cover,
          ),
          Image.asset(
            AppImages.profileOverlay,
            width: MediaQuery.of(context).size.width,
            height: 300,
            fit: BoxFit.cover,
          ),
          state.isLoading ? const Center(child: CircularProgressIndicator()) : SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).padding.top),
                  Padding(
                    padding: const EdgeInsets.only(top: 24.0, bottom: 16),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AppImages.veagleLogo,
                          colorFilter: const ColorFilter.mode(AppColors.accentPrimary, BlendMode.srcIn),
                          width: 24,
                          height: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(LocaleKeys.myProfile.tr(), style: dmSansBold(color: Colors.white, fontSize: 24),)
                      ],
                    ),
                  ),

                  ProfileAvatar(
                    imageUrl: state.user?.photo,
                    isLoading: state.isUpdateProfileLoading,
                    onBadgeTap: () {
                      showSelectImageOptionsSheet(
                        onCameraSelected: () {
                          viewModel.updateUserProfile(source: ImageSource.camera);
                        },
                        onGallerySelected: () {
                          viewModel.updateUserProfile(source: ImageSource.gallery);
                        },
                        onDeleteCurrentPhoto: state.user?.photo != null ? () {
                          viewModel.removeProfilePhoto();
                        } : null
                      );
                    },
                  ),

                  const SizedBox(height: 26,),

                  Text(player?.name??'', style: dmSansBold(color: Colors.white, fontSize: 20),),

                  const SizedBox(height: 8,),

                  if(player!= null) CopyButton(player: player,),

                  const SizedBox(height: 8,),

                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(player?.phone??'', style: dmSansRegular(color: Colors.white, fontSize: 14),)
                  ),

                  const SizedBox(height: 24,),

                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.onIsland,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        ProfileActionButton(
                          icon: AppImages.language,
                          title: LocaleKeys.language.tr(),
                          onClick: () async {
                            await showSelectLanguageBottomSheet(
                              onActionDone: (language) {
                                viewModel.updateLanguage(language: language);
                              }
                            );
                          },
                          suffix: Text(context.locale.languageCode == AppTranslations.arabicLocale.languageCode ? 'العربية' : 'English', style: dmSansMedium(color: AppColors.accentPrimary, fontSize: 17)),
                        ),
                        const Divider(color: AppColors.island,),
                        ProfileActionButton(
                          icon: AppImages.privacyPolicy,
                          title: LocaleKeys.privacyPolicy.tr(),
                          onClick: () {
                            appRouter.navigate(WebRouteRoute(url: Uri.parse(AppConst.privacyPolicyUrl), title: LocaleKeys.privacyPolicy.tr()));
                          },
                        ),
                        const Divider(color: AppColors.island,),
                        ProfileActionButton(
                          icon: AppImages.terms,
                          title: LocaleKeys.termsAndConditions.tr(),
                          onClick: () {
                            appRouter.navigate(WebRouteRoute(url: Uri.parse(AppConst.termsAndConditionsUrl), title: LocaleKeys.termsAndConditions.tr()));
                          },
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 16,),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonTertiary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                      onPressed: () {
                        showConfirmationDialog(
                          icon: SvgPicture.asset(AppImages.delete),
                          title: LocaleKeys.logout.tr(),
                          message: LocaleKeys.logoutConfirmationMessage.tr(),
                          actionTitle: LocaleKeys.logout.tr(),
                          onAction: () {
                            appRouter.maybePop();
                            viewModel.logout();
                          }
                        );
                      },
                      child: Align(
                        alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
                        child: Text(
                          LocaleKeys.logout.tr(),
                          style: dmSansRegular(color: AppColors.tartOrange, fontSize: 17),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24,),
                  VeagleTextButton(
                    text: LocaleKeys.deleteAccount.tr(),
                    style: dmSansRegular(color: AppColors.tartOrange, fontSize: 17),
                    onPressed: () {
                      showConfirmationDialog(
                          icon: SvgPicture.asset(AppImages.delete),
                          title: LocaleKeys.deleteAccount.tr(),
                          message: LocaleKeys.deleteAccountConfirmationMsg.tr(),
                          actionTitle: LocaleKeys.delete.tr(),
                          onAction: () {
                            appRouter.maybePop();
                            viewModel.deleteAccount();
                          }
                      );
                    },
                  ),
                  const SizedBox(height: 32,)
                ],
              ),
            ),
          )
        ]
      ),
    );
  }
}
