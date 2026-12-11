import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/config/app_config.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:smartbill_app/core/errors/app_exception.dart';
import 'package:smartbill_app/core/storage/secure_storage_service.dart';

class ApiClient {
  ApiClient({
    required AppConfig config,
    required TokenStorage tokenStorage,
    Dio? dio,
  })  : _tokenStorage = tokenStorage,
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: config.apiBaseUrl,
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 15),
                sendTimeout: const Duration(seconds: 15),
                headers: const {
                  'Content-Type': 'application/json',
                  'Accept': 'application/json',
                },
              ),
            ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _tokenStorage.getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          final statusCode = error.response?.statusCode;
          final requestOptions = error.requestOptions;
          final alreadyRetried = requestOptions.extra['_retried'] == true;
          final isAuthEndpoint = requestOptions.path == '/api/v1/auth/login' ||
              requestOptions.path == '/api/v1/auth/register' ||
              requestOptions.path == '/api/v1/auth/refresh';

          if (statusCode == 401 && !alreadyRetried && !isAuthEndpoint) {
            final refreshed = await _tryRefreshToken();
            if (refreshed) {
              final newToken = await _tokenStorage.getAccessToken();
              if (newToken != null && newToken.isNotEmpty) {
                requestOptions.headers['Authorization'] = 'Bearer $newToken';
                requestOptions.extra['_retried'] = true;
                try {
                  final retryResponse = await _dio.fetch<dynamic>(requestOptions);
                  handler.resolve(retryResponse);
                  return;
                } on DioException catch (retryError) {
                  handler.next(retryError);
                  return;
                }
              }
            }
          }
          handler.next(error);
        },
      ),
    );
  }

  final Dio _dio;
  final TokenStorage _tokenStorage;
  Completer<bool>? _refreshCompleter;

  Future<bool> _tryRefreshToken() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    final completer = Completer<bool>();
    _refreshCompleter = completer;

    try {
      final refreshToken = await _tokenStorage.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        completer.complete(false);
        return false;
      }

      final refreshDio = Dio(
        BaseOptions(
          baseUrl: _dio.options.baseUrl,
          connectTimeout: _dio.options.connectTimeout,
          receiveTimeout: _dio.options.receiveTimeout,
          sendTimeout: _dio.options.sendTimeout,
          headers: const {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      final response = await refreshDio.post<Map<String, dynamic>>(
        '/api/v1/auth/refresh',
        data: {'refresh_token': refreshToken},
      );
      final data = response.data;
      if (data == null) {
        await _tokenStorage.clearTokens();
        completer.complete(false);
        return false;
      }

      final newAccess = data['access_token'] as String;
      final newRefresh = data['refresh_token'] as String;
      final userMap = data['user'] as Map<String, dynamic>;
      await _tokenStorage.saveTokens(
        accessToken: newAccess,
        refreshToken: newRefresh,
        userId: userMap['id'] as String,
      );
      completer.complete(true);
      return true;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await _tokenStorage.clearTokens();
      }
      completer.complete(false);
      return false;
    } catch (_) {
      completer.complete(false);
      return false;
    } finally {
      _refreshCompleter = null;
    }
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get<T>(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
  }) async {
    try {
      return await _dio.post<T>(path, data: data);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
  }) async {
    try {
      return await _dio.put<T>(path, data: data);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
  }) async {
    try {
      return await _dio.patch<T>(path, data: data);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  static AppException mapDioException(DioException exception) {
    if (exception.type == DioExceptionType.connectionTimeout ||
        exception.type == DioExceptionType.sendTimeout ||
        exception.type == DioExceptionType.receiveTimeout ||
        exception.type == DioExceptionType.connectionError) {
      return const NetworkException(
        'Server is unreachable. SmartBill continues operating with local data.',
        code: 'SERVER_UNREACHABLE',
        isOffline: true,
      );
    }

    final response = exception.response;
    final statusCode = response?.statusCode;
    final data = response?.data;

    String? apiCode;
    String? apiMessage;

    if (data is Map<String, dynamic>) {
      final errorObj = data['error'];
      if (errorObj is Map<String, dynamic>) {
        apiCode = errorObj['code'] as String?;
        apiMessage = errorObj['message'] as String?;
      } else if (data['detail'] is String) {
        apiMessage = data['detail'] as String;
      }
    }

    if (statusCode == 401) {
      return UnauthorizedException(
        apiMessage ?? 'Session expired. Please sign in again.',
        code: apiCode ?? 'UNAUTHORIZED',
      );
    }

    if (statusCode == 422) {
      return ValidationException(
        apiMessage ?? 'Please review the submitted fields.',
        code: apiCode ?? 'VALIDATION_ERROR',
      );
    }

    return ApiException(
      apiMessage ?? exception.message ?? 'Unexpected server response.',
      code: apiCode ?? 'API_ERROR',
      statusCode: statusCode,
    );
  }
}

final apiClientProvider = Provider<ApiClient>((ref) {
  final config = ref.watch(appConfigProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);
  return ApiClient(config: config, tokenStorage: tokenStorage);
});
