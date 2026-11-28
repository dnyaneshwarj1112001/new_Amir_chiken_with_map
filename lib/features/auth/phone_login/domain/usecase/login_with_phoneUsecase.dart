import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meatzo/core/errror/failuers.dart';
import 'package:meatzo/features/auth/phone_login/domain/entities/userentity.dart';
import 'package:meatzo/features/auth/phone_login/domain/repository/auth_repository.dart';

class LoginWithPhoneusecase {
  final Authrepository authrepository;
  LoginWithPhoneusecase(this.authrepository);

  Future<Either<Failure, OtpResponseEntity>> call(
      Loginwithphoneparams params) async {
    return await authrepository.loginByPhoneNumber(params.mobileNumber);
  }
}

class Loginwithphoneparams extends Equatable {
  final String mobileNumber;
  const Loginwithphoneparams({required this.mobileNumber});

  @override
  List<Object?> get props => [mobileNumber];
}
