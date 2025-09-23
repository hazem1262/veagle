import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class ArabicToEnglishNumberFormatter extends TextInputFormatter {
  static const arabicDigits = ['٠','١','٢','٣','٤','٥','٦','٧','٨','٩'];
  static const englishDigits = ['0','1','2','3','4','5','6','7','8','9'];

  String _convertArabicToEnglish(String input) {
    for (int i = 0; i < arabicDigits.length; i++) {
      input = input.replaceAll(arabicDigits[i], englishDigits[i]);
    }
    return input;
  }

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final converted = _convertArabicToEnglish(newValue.text);
    return newValue.copyWith(
      text: converted,
      selection: TextSelection.collapsed(offset: converted.length),
    );
  }
}
