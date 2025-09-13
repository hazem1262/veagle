import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

class DateHelper {
  static const String ymdWithDash = 'yyyy-MM-dd';
  static const String ymdWithSlash = 'yyyy/MM/dd';
  static const String ymdWithSpace = 'yyyy MM dd';
  static const String ymdWithComma = 'yyyy,MM,dd';
  static const String ymdHHMM = 'yyyy-MM-dd HH:mm a';
  static const String HHMM = 'HH:mm a';
  static const String mmmDDHHMMA = 'MMM dd, HH:mm a';
  static const String yyyymmmDDHHMMA = 'MMM dd yyyy . HH:mm a';
}

String formatString(String unFormattedString, {String? format}) {
  DateTime? dt = DateTime.tryParse(unFormattedString);
  if(dt != null) {
    return DateFormat(format??DateHelper.ymdWithComma).format(dt);
  } else {
    return unFormattedString;
  }
}

String formatDate(DateTime dateTime, {String? format}) {
  try {
    return DateFormat(format??DateHelper.ymdWithComma).format(dateTime);
  } catch (e) {
    debugPrint('Error formatting date: $e');
    return dateTime.toString();
  }
}

String formatDateTimeForServer(DateTime dateTime) {
  // Format the DateTime object
  String formattedDate = dateTime.toIso8601String();
  debugPrint('formatted date: $formattedDate');
  // Add the time zone offset
  String offset = dateTime.timeZoneOffset.isNegative ? '-' : '+';
  offset += dateTime.timeZoneOffset.inHours.toString().padLeft(2, '0');
  offset += ':';
  offset += (dateTime.timeZoneOffset.inMinutes.remainder(60)).toString().padLeft(2, '0');

  // Combine date and offset
  String result = formattedDate.substring(0, 19) + offset;
  debugPrint('formatted dateTime: $result');
  return formattedDate;
}