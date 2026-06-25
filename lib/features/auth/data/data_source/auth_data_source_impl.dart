import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../data/external/renttify/endpoints.dart';
import '../../../../data/external/rest_api_client.dart';
import '../../../../data/external/wrg_response.dart';
import '../../domain/datasource/auth_data_source.dart';
import '../../domain/model/user.dart';

part 'auth_data_source_impl.g.dart';

@riverpod
AuthDataSource authDataSource(Ref ref) {
  return RemoteAuthDataSourceImpl(
    restClient: ref.read(restApiClientProvider),
  );
}

class RemoteAuthDataSourceImpl implements AuthDataSource {
  final RestApiClient restClient;

  RemoteAuthDataSourceImpl({
    required this.restClient,
  });

  @override
  Future<WrgResponse<ApiMessage>> sendOtp({
    required String phoneNumber,
    required String countryCode,
  }) async {
    final response = await restClient.post(
      endpoint: RenttifyEndpoints.sendOtp,
      body: {
        'phoneNumber': phoneNumber,
        'countryCode': countryCode,
      },
      decoder: (map) => ApiMessage.fromMap(map),
    );
    return response;
  }

  @override
  Future<WrgResponse<User>> verifyOtp({
    required String phoneNumber,
    required String countryCode,
    required String otp,
  }) async {
    final response = await restClient.post(
      endpoint: RenttifyEndpoints.verifyOtp,
      body: {
        'phoneNumber': phoneNumber,
        'countryCode': countryCode,
        'otp': otp,
      },
      decoder: (map) {
        return User.fromAuthResponse(
          data: map['user'],
          jwtToken: map['jwt'] as String,
        );
      },
    );
    return response;
  }

  @override
  Future<WrgResponse<ApiMessage>> logout() async {
    final response = await restClient.post(
      endpoint: RenttifyEndpoints.logout,
      body: {},
      decoder: (map) => ApiMessage.fromMap(map),
    );
    return response;
  }

  @override
  Future<WrgResponse<ApiMessage>> deleteAccount() async {
    final response = await restClient.delete(
      endpoint: RenttifyEndpoints.deleteAccount,
      decoder: (map) => ApiMessage.fromMap(map),
    );
    return response;
  }

  @override
  Future<WrgResponse<User>> getUserDetails() async {
    final response = await restClient.get(
      endpoint: RenttifyEndpoints.userDetails,
      params: {},
      decoder: (map) {
        return User.fromAuthResponse(
          data: map,
          jwtToken: '',
        );
      },
    );
    return response;
  }
}
