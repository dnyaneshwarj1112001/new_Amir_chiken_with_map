import 'package:equatable/equatable.dart';
import 'package:meatzo/features/auth/phone_login/domain/entities/userentity.dart';

abstract class LoginWithPhoneState extends Equatable {
  const LoginWithPhoneState();
  @override
  List<Object?> get props => [];
}

class LoginWithPhonneInical extends LoginWithPhoneState {}

class LoginWithPhoneLoading extends LoginWithPhoneState {}

class LogInWithPhoneSuccess extends LoginWithPhoneState {
  final OtpResponseEntity otpResponse;
  const LogInWithPhoneSuccess({required this.otpResponse});
  @override
  List<Object?> get props => [otpResponse];
}

class LogInWithPhoneError extends LoginWithPhoneState {
  final String errorMessage;
  const LogInWithPhoneError(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}
