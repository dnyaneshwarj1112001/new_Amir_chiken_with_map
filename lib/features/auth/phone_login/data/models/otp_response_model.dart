import 'package:json_annotation/json_annotation.dart';
import 'package:meatzo/features/auth/phone_login/domain/entities/userentity.dart';
part 'otp_response_model.g.dart';

@JsonSerializable()
class OtpResponseModel extends OtpResponseEntity {
  final bool hasError;
  const OtpResponseModel(
    super.otp,
    super.message,
    this.hasError,
  );

  factory OtpResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OtpResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$OtpResponseModelToJson(this);
}
