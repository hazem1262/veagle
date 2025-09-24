import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:veagle/utils/const/images.dart';

class VeagleImage extends StatelessWidget {
  const VeagleImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit,
    this.placeHolderImage = AppImages.placeholder,
    this.placeHolderPadding = EdgeInsets.zero,
    this.imageBuilder
  });
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final String placeHolderImage;
  final EdgeInsetsGeometry placeHolderPadding;
  final ImageWidgetBuilder? imageBuilder;

  Widget getPlaceHolder() => Padding(
    padding: placeHolderPadding,
    child: Image.asset(
        placeHolderImage,
      width: width,
      height: height,
      fit: fit,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      placeholder: (context, url) => getPlaceHolder(),
      errorWidget: (context, url, error) => getPlaceHolder(),
      imageBuilder: imageBuilder,
      fit: fit,
    );
  }
}
