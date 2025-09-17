import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:veagle/utils/const/images.dart';
import 'package:veagle/utils/theme/app_colors.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.onBadgeTap,
    this.isLoading = false,
    this.imageUrl
  });

  final String? imageUrl;
  final GestureTapCallback onBadgeTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        buildImageOrPlaceholder(imageUrl: imageUrl),
        if(isLoading == false) Positioned(
          right: 0,
          bottom: 0, // move to .top if you prefer that variant
          child: Container(
            width: badgeSize + ring,
            height: badgeSize + ring,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black.withOpacity(.2), width: ring / 2),
            ),
            child: Center(
                child: Container(
                  width: badgeSize,
                  height: badgeSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.accentPrimary
                  ),
                  child: Center(
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onBadgeTap,
                      child: SizedBox(
                        child: SvgPicture.asset(
                          imageUrl == null ? AppImages.camera: AppImages.edit,
                          width: 16,
                          height: 16,
                        ),
                      ),
                    ),
                  ),
                )
            ),
          ),
        ),
        if(isLoading) const Padding(
          padding: EdgeInsets.only(top: 32.0, left: 32.0),
          child: CircularProgressIndicator(),
        )
      ],
    );
  }
}

Widget buildImageOrPlaceholder({
  required String? imageUrl,
  double size = avatarSize
}) {
  debugPrint("ImageUrl: $imageUrl");
  if (imageUrl != null && imageUrl.isNotEmpty) {
    return ClipOval(
      child: Image.network(
        imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholder(size: size),
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _placeholder(size: size, showSpinner: true);
        },
      ),
    );
  }
  return _placeholder(size: size);
}

Widget _placeholder({double size = avatarSize, bool showSpinner = false}) {
  return Image.asset(
    AppImages.userProfilePlaceholder,
    width: size,
    height: size,
    fit: BoxFit.fill,
  );
}

const double avatarSize = 112;
const double badgeSize = 34;
const double ring = 6;