import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/env/app_env.dart';
import '../../core/localization/app_localization_service.dart';
import '../../core/network/rest_client.dart';
import '../../core/util/logger.dart';
import 'renttify/mock_api_interceptor.dart';
import 'wrg_response.dart';

part 'rest_api_client.g.dart';

final kApiUrl = '${AppEnv.baseUrl}/api';

/// Toggle this to false to connect to the real remote API baseUrl.
const bool kUseMockApi = true;

enum StatusCode {
  unauthorized(401);

  const StatusCode(this.value);
  final int value;
}

@riverpod
class UserSessionExpiredState extends _$UserSessionExpiredState {
  @override
  ApiError? build() => null;

  set error(ApiError? e) => state = e;
  ApiError? get error => state;
}

abstract class RestApiClient {
  Future<WrgResponse<T>> get<T>({
    required String endpoint,
    required Map<String, dynamic> params,
    required T Function(dynamic) decoder,
  });
  Future<WrgResponse<T>> post<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    required T Function(dynamic) decoder,
    Map<String, dynamic>? params,
  });
  Future<WrgResponse<T>> delete<T>({
    required String endpoint,
    required T Function(dynamic data) decoder,
    Map<String, dynamic>? params,
    Map<String, dynamic>? body,
  });
}

class AuthInterceptor extends Interceptor {
  final Ref ref;
  AuthInterceptor({
    required this.ref,
  });

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = ref.read(tokenCallbackProvider)();
    if (token != null && token.isNotEmpty) {
      options.headers.addAll(
        {
          'Authorization': 'Bearer $token',
        },
      );
    }
    debugPrint('JWT Token: $token');
    handler.next(options);
  }
}

@riverpod
RestApiClient restApiClient(Ref ref) {
  final dio = Dio();
  dio.options.baseUrl = kApiUrl;
  
  if (kUseMockApi) {
    dio.interceptors.add(MockApiInterceptor());
  }

  dio.interceptors.add(
    LogInterceptor(
      responseBody: true,
      requestBody: true,
    ),
  );
  dio.interceptors.add(AuthInterceptor(ref: ref));
  return _DioApiClient(dio: dio, ref: ref);
}

class _DioApiClient extends RestApiClient {
  final Dio dio;
  final Ref ref;
  _DioApiClient({
    required this.dio,
    required this.ref,
  });

  @override
  Future<WrgResponse<T>> get<T>({
    required String endpoint,
    required Map<String, dynamic> params,
    required T Function(dynamic data) decoder,
  }) async {
    try {
      final response = await dio.get(endpoint, queryParameters: params);
      return _parseResponse(response, decoder);
    } on DioException catch (e) {
      return _parseResponse(e.response, decoder);
    }
  }

  @override
  Future<WrgResponse<T>> post<T>({
    required String endpoint,
    required Map<String, dynamic> body,
    required T Function(dynamic data) decoder,
    Map<String, dynamic>? params,
  }) async {
    try {
      final response =
          await dio.post(endpoint, data: body, queryParameters: params);
      return _parseResponse(response, decoder);
    } on DioException catch (e) {
      return _parseResponse(e.response, decoder);
    }
  }

  @override
  Future<WrgResponse<T>> delete<T>({
    required String endpoint,
    required T Function(dynamic data) decoder,
    Map<String, dynamic>? params,
    Map<String, dynamic>? body,
  }) async {
    try {
      final response = await dio.delete(
        endpoint,
        data: body,
        queryParameters: params,
      );
      return _parseResponse(response, decoder);
    } on DioException catch (e) {
      return _parseResponse(e.response, decoder);
    }
  }

  WrgResponse<T> _parseResponse<T>(
    Response<dynamic>? response,
    T Function(dynamic data) decoder,
  ) {
    try {
      return WrgResponse(data: decoder(response?.data));
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      if (response?.data is Map) {
        if (response?.data['error'] == null) {
          return _generateGenericErrorResponse(
            status: response?.statusCode ?? 503,
          );
        }
        final error = ApiError.fromMap(response?.data['error']);
        if (response?.statusCode == StatusCode.unauthorized.value) {
          ref.read(userSessionExpiredStateProvider.notifier).error = error;
        }
        return WrgResponse(error: error);
      } else if (response?.data == null) {
        LogUtil.log('Response', response);
        return _generateGenericErrorResponse();
      }
    }

    return _generateGenericErrorResponse();
  }

  WrgResponse<T> _generateGenericErrorResponse<T>({int status = 503}) {
    return WrgResponse<T>(
      error: ApiError(
        status: status,
        name: ref
            .read(localizationServiceProvider)
            .networkError,
        message:
            ref.read(localizationServiceProvider).unableToConnect,
      ),
    );
  }
}
