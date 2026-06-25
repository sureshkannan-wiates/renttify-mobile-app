import 'package:dio/dio.dart';
import 'endpoints.dart';

class MockApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final path = options.path;

    if (path.endsWith(RenttifyEndpoints.sendOtp)) {
      // Simulate sending OTP
      final response = Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'message': 'OTP sent successfully to phone number.',
        },
      );
      Future.delayed(const Duration(seconds: 1), () {
        handler.resolve(response);
      });
      return;
    }

    if (path.endsWith(RenttifyEndpoints.verifyOtp)) {
      final body = options.data as Map<String, dynamic>? ?? {};
      final otp = body['otp'] as String?;
      final phoneNumber = body['phoneNumber'] as String?;
      final countryCode = body['countryCode'] as String?;

      if (otp == '123456') {
        final response = Response(
          requestOptions: options,
          statusCode: 200,
          data: {
            'jwt': 'mock_jwt_token_for_renttify',
            'user': {
              'id': 'mock_user_id_123',
              'phoneNumber': phoneNumber ?? '1234567890',
              'countryCode': countryCode ?? '+91',
              'name': 'Mock User',
              'email': 'mockuser@example.com',
            },
          },
        );
        Future.delayed(const Duration(seconds: 1), () {
          handler.resolve(response);
        });
      } else {
        final response = Response(
          requestOptions: options,
          statusCode: 400,
          data: {
            'error': {
              'status': 400,
              'name': 'ValidationError',
              'message': 'The OTP you entered is incorrect.',
            },
          },
        );
        Future.delayed(const Duration(seconds: 1), () {
          handler.resolve(response);
        });
      }
      return;
    }

    if (path.endsWith(RenttifyEndpoints.logout)) {
      final response = Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'message': 'Logged out successfully.',
        },
      );
      handler.resolve(response);
      return;
    }

    if (path.endsWith(RenttifyEndpoints.deleteAccount)) {
      final response = Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'message': 'Account deleted successfully.',
        },
      );
      handler.resolve(response);
      return;
    }

    if (path.endsWith(RenttifyEndpoints.userDetails)) {
      final response = Response(
        requestOptions: options,
        statusCode: 200,
        data: {
          'id': 'mock_user_id_123',
          'phoneNumber': '1234567890',
          'countryCode': '+91',
          'name': 'Mock User',
          'email': 'mockuser@example.com',
        },
      );
      handler.resolve(response);
      return;
    }

    handler.next(options);
  }
}
