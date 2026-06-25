import '../../../../data/external/wrg_response.dart';
import '../model/user.dart';

abstract class AuthDataSource {
  Future<WrgResponse<ApiMessage>> sendOtp({
    required String phoneNumber,
    required String countryCode,
  });

  Future<WrgResponse<User>> verifyOtp({
    required String phoneNumber,
    required String countryCode,
    required String otp,
  });

  Future<WrgResponse<ApiMessage>> logout();

  Future<WrgResponse<ApiMessage>> deleteAccount();

  Future<WrgResponse<User>> getUserDetails();
}
