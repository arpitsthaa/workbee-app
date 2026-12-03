import 'dart:async';

import 'package:dio/dio.dart';

import '../constants/api_constants.dart';
import 'token_service.dart';

class ApiClient {
  ApiClient._();

  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 30),
            sendTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
            responseType: ResponseType.plain,
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
            validateStatus: (_) => true,
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) async {
              if (options.extra['skipAuth'] != true) {
                final token = await TokenService.getToken();
                if (token != null && token.isNotEmpty) {
                  options.headers['Authorization'] = 'Token $token';
                }
              }
              handler.next(options);
            },
          ),
        );

  static Options options({Duration? timeout, bool skipAuth = false}) {
    return Options(
      connectTimeout: timeout,
      sendTimeout: timeout,
      receiveTimeout: timeout,
      extra: skipAuth ? {'skipAuth': true} : const {},
    );
  }

  static Future<Response<String>> get(Uri uri, {Duration? timeout}) {
    return _send(
      () => dio.get<String>(uri.toString(), options: options(timeout: timeout)),
    );
  }

  static Future<Response<String>> post(
    Uri uri, {
    Object? body,
    Duration? timeout,
    bool skipAuth = false,
  }) {
    return _send(
      () => dio.post<String>(
        uri.toString(),
        data: body,
        options: options(timeout: timeout, skipAuth: skipAuth),
      ),
    );
  }

  static Future<Response<String>> put(
    Uri uri, {
    Object? body,
    Duration? timeout,
  }) {
    return _send(
      () => dio.put<String>(
        uri.toString(),
        data: body,
        options: options(timeout: timeout),
      ),
    );
  }

  static Future<Response<String>> patch(
    Uri uri, {
    Object? body,
    Duration? timeout,
  }) {
    return _send(
      () => dio.patch<String>(
        uri.toString(),
        data: body,
        options: options(timeout: timeout),
      ),
    );
  }

  static Future<Response<String>> delete(Uri uri, {Duration? timeout}) {
    return _send(
      () => dio.delete<String>(
        uri.toString(),
        options: options(timeout: timeout),
      ),
    );
  }

  static Future<Response<String>> _send(
    Future<Response<String>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (isTimeout(error)) {
        throw TimeoutException('Request timed out.');
      }
      rethrow;
    }
  }

  static bool isTimeout(DioException error) {
    return error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.transformTimeout;
  }
}
