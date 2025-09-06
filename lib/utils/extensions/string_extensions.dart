import 'package:flutter/material.dart';

extension StringExtensions on String {

  String addSaPhoneSuffix() {
    return '$saSuffix$this';
  }
}

extension OptionalStringExtensions on String? {
  bool couldBeShown() {
    return this != null && this?.trim() != "" && this != "null" && this?.trim() != "-";
  }
}

const String saSuffix = "+966";