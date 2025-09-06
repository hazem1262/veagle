import 'package:veagle/data/utils/api_error/api_error.dart';

abstract class StatusCodes {
  static int cartExpiredStatusCode = 409;
  static int success = 200;
  static int paymentNotComplete = 206;
  static int connectionTimeOut = 408;
  static int notFound = 404;
  static int unAuthorize = 401;
}
