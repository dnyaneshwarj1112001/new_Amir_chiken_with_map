import 'package:meatzo/features/auth/phone_login/domain/usecase/verify_otp_usecase.dart';
import 'package:meatzo/features/auth/phone_login/presentation/bloc/otp_verification_state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OtpVerificationCubit extends Cubit<OtpVerificationState> {
  final VerifyOtpUseCase verifyOtpUseCase;
  OtpVerificationCubit(this.verifyOtpUseCase) : super(OtpVerificationInitial());

  void verifyOtp(String phoneNumber, String otp) async {
    emit(OtpVerificationLoading());

    final result = await verifyOtpUseCase(VerifyOtpparams(phoneNumber, otp));

    await result.fold(
      (failuer) async {
        emit(OtpVerificationFailure(error: failuer.message));
      },
      (authresponse) async {
        try {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("auth_token", authresponse.token);
          final user = authresponse.user;
          if (user != null) {
            await prefs.setString("user_id", user.id.toString());
            await prefs.setString("user_name", user.name ?? "");
            await prefs.setString("user_phone", user.mobileNumber.toString());
            await prefs.setString(
                "user_email", user.profilePhotoUrl.toString());
          }

          emit(OtpVerificationSuccess(response: authresponse));
        } catch (e) {
          emit(OtpVerificationFailure(
              error: "Failed to save local session: $e"));
        }
      },
    );
  }
}
