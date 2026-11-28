import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meatzo/core/errror/failuers.dart';
import 'package:meatzo/features/auth/phone_login/domain/entities/auth_token_entities.dart';
import 'package:meatzo/features/auth/phone_login/domain/repository/auth_repository.dart';

class VerifyOtpUseCase {
  final Authrepository authrepository;
  VerifyOtpUseCase(this.authrepository);

  Future<Either<Failure, AuthResponseEntity>> call(VerifyOtpparams params) {
    return authrepository.verifyOtp(params.mobileNumber, params.otp);
  }
}

class VerifyOtpparams extends Equatable {
  final String mobileNumber;
  final String otp;
  const VerifyOtpparams(this.mobileNumber, this.otp);
  @override
  List<Object?> get props => [mobileNumber, otp];
}
