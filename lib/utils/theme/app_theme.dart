
import 'package:flutter/material.dart';
import 'package:veagle/utils/theme/app_fonts.dart';

TextStyle financierMedium({
  required Color color,
  required double fontSize,
  TextDecoration? decoration
}) {
  return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: AppFonts.testFinancierDisplayMedium,
      fontWeight: FontWeight.w500,
      decoration: decoration
  );
}

TextStyle coolveticaRegular({
  required Color color,
  required double fontSize,
  TextDecoration? decoration,
  double letterSpacing = 0.0,
  double? height
}) {
  return TextStyle(
    color: color,
    fontSize: fontSize,
    fontFamily: AppFonts.coolveticaRegular,
    fontWeight: FontWeight.w400,
    decoration: decoration,
    letterSpacing: letterSpacing,
    height: height
  );
}

TextStyle dmSansMedium({
  required Color color,
  required double fontSize,
  TextDecoration? decoration
}) {
  return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: AppFonts.dmSansMedium,
      fontWeight: FontWeight.w500,
      decoration: decoration
  );
}