import 'package:meatzo/core/network/api_client.dart';
import 'package:meatzo/features/auth/phone_login/data/models/otp_response_model.dart';

import 'package:meatzo/features/auth/phone_login/domain/entities/auth_token_entities.dart';

abstract class AuthRemoteDataSource {
  Future<OtpResponseModel> loginByPhoneNumber(String phoneNumber);

  Future<AuthResponseEntity> verifyOtp(
      {required String phoneNumber, required String otp});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;
  AuthRemoteDataSourceImpl(this.apiClient);
  @override
  Future<OtpResponseModel> loginByPhoneNumber(String phoneNumber) async {
    return await apiClient.login({"mobile_number": phoneNumber});
  }

  @override
  Future<AuthResponseEntity> verifyOtp(
      {required String phoneNumber, required String otp}) async {
    return await apiClient.verifyOtp({
      "mobile_number": phoneNumber,
      "otp": otp,
    });
  }
}
