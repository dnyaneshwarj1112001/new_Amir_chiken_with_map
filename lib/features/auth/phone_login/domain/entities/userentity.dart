import 'package:equatable/equatable.dart';

class OtpResponseEntity extends Equatable {
  final String? message;
  final int? otp;

  const OtpResponseEntity(this.otp, this.message);

  @override
  List<Object?> get props => [message, otp];
}
