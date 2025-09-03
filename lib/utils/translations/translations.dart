import 'package:flutter/material.dart';

abstract class AppTranslations {
  static const englishLocale = Locale('en');
  static const arabicLocale = Locale('ar');
  static List<Locale> localeList = [englishLocale, arabicLocale];
  static const Locale fallbackLocale = englishLocale;
}