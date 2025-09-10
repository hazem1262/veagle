import 'package:veagle/utils/utils.dart';

extension StringExtensions on String {

  String addSaPhoneSuffix() {
    return '$saSuffix$this';
  }

  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}

extension OptionalStringExtensions on String? {
  bool couldBeShown() {
    return this != null && this?.trim() != "" && this != "null" && this?.trim() != "-";
  }
}

const String saSuffix = "+966";

String localized({required String englishValue, required String arabicValue}) {
  return isArabic ? arabicValue : englishValue;
}