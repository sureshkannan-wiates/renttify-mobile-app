// ignore_for_file: constant_identifier_names

import 'package:dio/dio.dart';
import '../util/logger.dart';

class ServiceResult<T> {
  final ServiceStatusCode statusCode;
  final String? message;
  final T? content;

  const ServiceResult({
    required this.statusCode,
    this.message,
    required this.content,
  });

  /// Returns true for 2xx success codes.
  bool get isSuccess {
    final code = StatusCode[statusCode];
    return code != null && code >= 200 && code < 300;
  }

  /// Returns true when [statusCode] is [ServiceStatusCode.OK] or any 2xx.
  bool get isOk => statusCode == ServiceStatusCode.OK;

  /// Returns true when the request failed for any reason.
  bool get isFailure => !isSuccess;

  /// Convenience: returns true for network-level failures.
  bool get isNetworkFailure => statusCode == ServiceStatusCode.NetworkFailure;

  /// Convenience: returns true for unexpected client/system errors.
  bool get isSystemException => statusCode == ServiceStatusCode.SystemException;

  @override
  String toString() =>
      'ServiceResult(statusCode: $statusCode, message: $message, content: $content)';
}

class APIConfiguration {
  final String baseUrl;
  final String service;
  final String version;

  const APIConfiguration({
    required this.baseUrl,
    required this.service,
    required this.version,
  });

  /// Builds the full API base path: baseUrl/service/version
  String get apiBase => '$baseUrl/$service/$version';
}

ServiceStatusCode resolveStatusCode(int statusCode) {
  try {
    return StatusCode.entries
        .firstWhere((entry) => entry.value == statusCode)
        .key;
  } catch (e, s) {
    LogUtil.log('resolveStatusCode', 'Error resolving $statusCode: $e\n$s');
    return ServiceStatusCode.SystemException;
  }
}

extension ServiceResultExtension on Response {
  /// Decodes a [Response] into a [ServiceResult<T>].
  ServiceResult<T> getAPIServiceResult<T>(
    T Function(Map<String, dynamic>) fromJson,
  ) {
    try {
      String? message;
      T? content;

      try {
        final rawData = data as Map<String, dynamic>;

        // Decode the typed content
        content = fromJson(rawData);

        // Extract the optional 'message' field from the raw response
        try {
          message = rawData['message'] as String?;
        } catch (_) {
          message = '';
        }
      } catch (e, s) {
        LogUtil.log(
          'ServiceResult.decode',
          'Error decoding response: $e\nStack: $s',
        );
        return ServiceResult(
          statusCode: resolveStatusCode(statusCode ?? 999),
          message: e.toString(),
          content: content,
        );
      }

      return ServiceResult(
        statusCode: resolveStatusCode(statusCode ?? 999),
        message: message,
        content: content,
      );
    } catch (e, s) {
      LogUtil.log(
        'ServiceResult.parse',
        'Unexpected error: $e\nStack: $s',
      );
      return ServiceResult(
        statusCode: ServiceStatusCode.SystemException,
        message: e.toString(),
        content: null,
      );
    }
  }
}

enum ServiceStatusCode {
  Continue,
  SwitchingProtocols,
  Processing,
  EarlyHints,
  OK,
  Created,
  Accepted,
  NonAuthoritativeInformation,
  NoContent,
  ResetContent,
  PartialContent,
  MultiStatus,
  AlreadyReported,
  IMUsed,
  MultipleChoices,
  Ambiguous,
  MovedPermanently,
  Moved,
  Found,
  Redirect,
  SeeOther,
  RedirectMethod,
  NotModified,
  UseProxy,
  Unused,
  TemporaryRedirect,
  RedirectKeepVerb,
  PermanentRedirect,
  BadRequest,
  Unauthorized,
  PaymentRequired,
  Forbidden,
  NotFound,
  MethodNotAllowed,
  NotAcceptable,
  ProxyAuthenticationRequired,
  RequestTimeout,
  Conflict,
  Gone,
  LengthRequired,
  PreconditionFailed,
  RequestEntityTooLarge,
  RequestUriTooLong,
  UnsupportedMediaType,
  RequestedRangeNotSatisfiable,
  ExpectationFailed,
  MisdirectedRequest,
  UnprocessableEntity,
  Locked,
  FailedDependency,
  UpgradeRequired,
  PreconditionRequired,
  TooManyRequests,
  RequestHeaderFieldsTooLarge,
  UnavailableForLegalReasons,
  InternalServerError,
  NotImplemented,
  BadGateway,
  ServiceUnavailable,
  GatewayTimeout,
  HttpVersionNotSupported,
  VariantAlsoNegotiates,
  InsufficientStorage,
  LoopDetected,
  NotExtended,
  NetworkAuthenticationRequired,
  SystemException,
  NetworkFailure,
}

final StatusCode = <ServiceStatusCode, int>{
  ServiceStatusCode.Continue: 100,
  ServiceStatusCode.SwitchingProtocols: 101,
  ServiceStatusCode.Processing: 102,
  ServiceStatusCode.EarlyHints: 103,
  ServiceStatusCode.OK: 200,
  ServiceStatusCode.Created: 201,
  ServiceStatusCode.Accepted: 202,
  ServiceStatusCode.NonAuthoritativeInformation: 203,
  ServiceStatusCode.NoContent: 204,
  ServiceStatusCode.ResetContent: 205,
  ServiceStatusCode.PartialContent: 206,
  ServiceStatusCode.MultiStatus: 207,
  ServiceStatusCode.AlreadyReported: 208,
  ServiceStatusCode.IMUsed: 226,
  ServiceStatusCode.MultipleChoices: 300,
  ServiceStatusCode.Ambiguous: 300,
  ServiceStatusCode.MovedPermanently: 301,
  ServiceStatusCode.Moved: 301,
  ServiceStatusCode.Found: 302,
  ServiceStatusCode.Redirect: 302,
  ServiceStatusCode.SeeOther: 303,
  ServiceStatusCode.RedirectMethod: 303,
  ServiceStatusCode.NotModified: 304,
  ServiceStatusCode.UseProxy: 305,
  ServiceStatusCode.Unused: 306,
  ServiceStatusCode.TemporaryRedirect: 307,
  ServiceStatusCode.RedirectKeepVerb: 307,
  ServiceStatusCode.PermanentRedirect: 308,
  ServiceStatusCode.BadRequest: 400,
  ServiceStatusCode.Unauthorized: 401,
  ServiceStatusCode.PaymentRequired: 402,
  ServiceStatusCode.Forbidden: 403,
  ServiceStatusCode.NotFound: 404,
  ServiceStatusCode.MethodNotAllowed: 405,
  ServiceStatusCode.NotAcceptable: 406,
  ServiceStatusCode.ProxyAuthenticationRequired: 407,
  ServiceStatusCode.RequestTimeout: 408,
  ServiceStatusCode.Conflict: 409,
  ServiceStatusCode.Gone: 410,
  ServiceStatusCode.LengthRequired: 411,
  ServiceStatusCode.PreconditionFailed: 412,
  ServiceStatusCode.RequestEntityTooLarge: 413,
  ServiceStatusCode.RequestUriTooLong: 414,
  ServiceStatusCode.UnsupportedMediaType: 415,
  ServiceStatusCode.RequestedRangeNotSatisfiable: 416,
  ServiceStatusCode.ExpectationFailed: 417,
  ServiceStatusCode.MisdirectedRequest: 421,
  ServiceStatusCode.UnprocessableEntity: 422,
  ServiceStatusCode.Locked: 423,
  ServiceStatusCode.FailedDependency: 424,
  ServiceStatusCode.UpgradeRequired: 426,
  ServiceStatusCode.PreconditionRequired: 428,
  ServiceStatusCode.TooManyRequests: 429,
  ServiceStatusCode.RequestHeaderFieldsTooLarge: 431,
  ServiceStatusCode.UnavailableForLegalReasons: 451,
  ServiceStatusCode.InternalServerError: 500,
  ServiceStatusCode.NotImplemented: 501,
  ServiceStatusCode.BadGateway: 502,
  ServiceStatusCode.ServiceUnavailable: 503,
  ServiceStatusCode.GatewayTimeout: 504,
  ServiceStatusCode.HttpVersionNotSupported: 505,
  ServiceStatusCode.VariantAlsoNegotiates: 506,
  ServiceStatusCode.InsufficientStorage: 507,
  ServiceStatusCode.LoopDetected: 508,
  ServiceStatusCode.NotExtended: 510,
  ServiceStatusCode.NetworkAuthenticationRequired: 0x1FF,
  ServiceStatusCode.NetworkFailure: 500,
  ServiceStatusCode.SystemException: 999,
};
