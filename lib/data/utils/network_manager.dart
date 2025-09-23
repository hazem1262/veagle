import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:dio_log/dio_log.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:veagle/data/utils/api_error/api_error.dart';
import 'package:veagle/data/utils/api_response/api_response.dart';
import 'package:veagle/data/utils/end_points.dart';
import 'package:veagle/data/utils/error_utils.dart';
import 'package:veagle/data/utils/network_request/network_request.dart';
import 'package:veagle/generated/locale_keys.g.dart';

class NetworkManager {
  final Dio _dio = Dio();

  NetworkManager() {
    _initDio();
  }

  // this function will used on stage version, the back end team want to convert base url to custom baseurl to use locale url.
  resetDio() {
    _initDio();
  }

  void _initDio() {
    _dio.options.connectTimeout = null;
    _dio.options.receiveTimeout = null; // means no timeout limit.
    _dio.options.baseUrl = EndPoints.baseUrl;
    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () =>
    HttpClient()
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: true,
        compact: false,
      )
    );
    _dio.interceptors.add(DioLogInterceptor());
  }

  Future<ApiResponse<T>> perform<T>({
    required NetworkRequest request,
  }) async {
    Response? response = await performPrimitive(request: request,);
    return ApiResponse<T>.fromJson(getJsonMapFromJsonString(response.toString()));
  }

  Future<Response?> performPrimitive({
    required NetworkRequest request,
  }) async {
    Response? response;
    try {
      response = await _dio.request<dynamic>(
        request.url,
        data: request.data,
        queryParameters: request.queryParams,
        options: _getOptions(request),
      );
    } on DioException catch (e, s) {
      debugPrint("network error: $e");
      debugPrint("network error stack trace: $s");
      handleRequestError(error: e, stacktrace: s);
    } on Exception catch (e, s) {
      debugPrint("network error something went wrong: $e");
      debugPrint("network error something went wrong stack trace: $s");
    }
    return response;
  }

  Options _getOptions(NetworkRequest request) {
    return Options(
      headers: request.headers,
      method: request.method.name,
      responseType: request.responseType,
    );
  }

  void handleRequestError({
    required DioException error,
    required StackTrace stacktrace,
  }) {
    debugPrint("error message: ${error.message}");
    debugPrint("error type: ${error.type}");

    // handle connection Error
    if(error.type == DioExceptionType.connectionError || error.type == DioExceptionType.sendTimeout || error.type == DioExceptionType.receiveTimeout || error.type == DioExceptionType.connectionTimeout) {
      throw ApiError(
        code: StatusCodes.connectionTimeOut,
        title: LocaleKeys.noConnection.tr(),
        message: LocaleKeys.pleaseMakeSureYourNetworkISFine.tr(),
      );
    }
    debugPrint("error data: ${error.response?.data["Errors"]}");
    // TODO ('add more error handlers, Validation, authorization,...')
    throw ApiError(
      code: error.response?.statusCode,
      message: error.response?.data["message"],
      errors: error.response?.data["errors"] != null ? Map<String, dynamic>.from((error.response?.data["errors"] as Map<String, dynamic>)) : null
    );
  }

  Map<String, dynamic> getJsonMapFromJsonString(String jsonString) {
    try {
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }
}