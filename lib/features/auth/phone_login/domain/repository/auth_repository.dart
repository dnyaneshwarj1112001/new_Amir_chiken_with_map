import 'package:fpdart/fpdart.dart';
import 'package:meatzo/core/errror/failuers.dart';

import 'package:meatzo/features/auth/phone_login/domain/entities/auth_token_entities.dart';
import 'package:meatzo/features/auth/phone_login/domain/entities/userentity.dart';

abstract class Authrepository {
  Future<Either<Failure, OtpResponseEntity>> loginByPhoneNumber(
      String mobileNumber);

  Future<Either<Failure, AuthResponseEntity>> verifyOtp(
    String mobileNumer,
    String otp,
  );
}
