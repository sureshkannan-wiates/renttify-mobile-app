import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../connectivity/network_connectivity.dart';
import '../env/app_env.dart';
import '../util/logger.dart';
import 'service_result.dart';

part 'rest_client.g.dart';

/// In-memory cache for the auth token to allow synchronous retrieval in interceptors.
final authTokenStateProvider = StateProvider<String?>((ref) => null);

final tokenCallbackProvider = Provider<String? Function()>(
  (ref) => () => ref.read(authTokenStateProvider),
  name: 'tokenCallbackProvider',
);

class AuthInterceptor extends Interceptor {
  final Ref _ref;

  const AuthInterceptor({required Ref ref}) : _ref = ref;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _ref.read(tokenCallbackProvider)();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    LogUtil.log(
      'AuthInterceptor',
      '→ ${options.method} ${options.uri}',
    );
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    LogUtil.log(
      'AuthInterceptor',
      '← ${response.statusCode} ${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      LogUtil.warning(
        'AuthInterceptor',
        '401 Unauthorized — token may have expired.',
      );
    }
    handler.next(err);
  }
}

abstract class RestClient {
  Future<ServiceResult<T>> get<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? params,
  });

  Future<ServiceResult<T>> post<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
  });

  Future<ServiceResult<T>> put<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
  });

  Future<ServiceResult<T>> patch<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
  });

  Future<ServiceResult<T>> delete<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? params,
    Map<String, dynamic>? body,
  });
}

@riverpod
RestClient restClient(Ref ref) {
  final dio = Dio();

  dio.options
    ..baseUrl = AppEnv.baseUrl
    ..connectTimeout = const Duration(seconds: 30)
    ..receiveTimeout = const Duration(seconds: 30)
    ..sendTimeout = const Duration(seconds: 30)
    ..headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

  dio.interceptors.addAll([
    LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (obj) => LogUtil.log('DIO', obj),
    ),
    AuthInterceptor(ref: ref),
  ]);

  return _DioRestClientImpl(dio: dio);
}

class _DioRestClientImpl extends RestClient {
  final Dio _dio;

  _DioRestClientImpl({required Dio dio})
      : _dio = dio;

  @override
  Future<ServiceResult<T>> get<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? params,
  }) async {
    if (!await _checkConnectivity<T>()) {
      return _noInternetResult();
    }
    try {
      final response = await _dio.get(endpoint, queryParameters: params);
      return response.getAPIServiceResult(decoder);
    } on DioException catch (e) {
      return _handleDioException(e);
    }
  }

  @override
  Future<ServiceResult<T>> post<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
  }) async {
    if (!await _checkConnectivity<T>()) {
      return _noInternetResult();
    }
    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        queryParameters: params,
      );
      return response.getAPIServiceResult(decoder);
    } on DioException catch (e) {
      return _handleDioException(e);
    }
  }

  @override
  Future<ServiceResult<T>> put<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
  }) async {
    if (!await _checkConnectivity<T>()) {
      return _noInternetResult();
    }
    try {
      final response = await _dio.put(
        endpoint,
        data: body,
        queryParameters: params,
      );
      return response.getAPIServiceResult(decoder);
    } on DioException catch (e) {
      return _handleDioException(e);
    }
  }

  @override
  Future<ServiceResult<T>> patch<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
  }) async {
    if (!await _checkConnectivity<T>()) {
      return _noInternetResult();
    }
    try {
      final response = await _dio.patch(
        endpoint,
        data: body,
        queryParameters: params,
      );
      return response.getAPIServiceResult(decoder);
    } on DioException catch (e) {
      return _handleDioException(e);
    }
  }

  @override
  Future<ServiceResult<T>> delete<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) decoder,
    Map<String, dynamic>? params,
    Map<String, dynamic>? body,
  }) async {
    if (!await _checkConnectivity<T>()) {
      return _noInternetResult();
    }
    try {
      final response = await _dio.delete(
        endpoint,
        data: body,
        queryParameters: params,
      );
      return response.getAPIServiceResult(decoder);
    } on DioException catch (e) {
      return _handleDioException(e);
    }
  }

  Future<bool> _checkConnectivity<T>() => NetworkConnectivity.isConnected();

  ServiceResult<T> _noInternetResult<T>() {
    return const ServiceResult(
      statusCode: ServiceStatusCode.NetworkFailure,
      message: 'No internet connection. Please check your network settings.',
      content: null,
    );
  }

  ServiceResult<T> _handleDioException<T>(DioException e) {
    LogUtil.error('RestClient', 'DioException: ${e.message}');

    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return const ServiceResult(
        statusCode: ServiceStatusCode.NetworkFailure,
        message: 'Network error. Please check your internet connection.',
        content: null,
      );
    }

    if (e.response != null) {
      final statusCode = resolveStatusCode(e.response!.statusCode ?? 999);
      String? message;
      try {
        message =
            (e.response!.data as Map<String, dynamic>)['message'] as String?;
      } catch (_) {
        message = e.message;
      }
      return ServiceResult(
        statusCode: statusCode,
        message: message ?? 'An error occurred.',
        content: null,
      );
    }

    return ServiceResult(
      statusCode: ServiceStatusCode.SystemException,
      message: e.message ?? 'An unexpected error occurred.',
      content: null,
    );
  }
}
