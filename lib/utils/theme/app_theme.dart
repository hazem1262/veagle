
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
      fontFamily: AppFonts.testFinancierDisplay,
      fontWeight: FontWeight.w500,
      decoration: decoration
  );
}

TextStyle coolveticaCondRegular({
  required Color color,
  required double fontSize,
  TextDecoration? decoration,
  double letterSpacing = 0.0,
  double? height
}) {
  return TextStyle(
    color: color,
    fontSize: fontSize,
    fontFamily: AppFonts.coolveticaCond,
    fontWeight: FontWeight.w400,
    decoration: decoration,
    letterSpacing: letterSpacing,
    height: height
  );
}

TextStyle dmSansRegular({
  required Color color,
  required double fontSize,
  TextDecoration? decoration
}) {
  return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: AppFonts.dmSans,
      fontWeight: FontWeight.w400,
      decoration: decoration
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
      fontFamily: AppFonts.dmSans,
      fontWeight: FontWeight.w500,
      decoration: decoration
  );
}

TextStyle dmSansBold({
  required Color color,
  required double fontSize,
  TextDecoration? decoration
}) {
  return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: AppFonts.dmSans,
      fontWeight: FontWeight.w700,
      decoration: decoration
  );
}