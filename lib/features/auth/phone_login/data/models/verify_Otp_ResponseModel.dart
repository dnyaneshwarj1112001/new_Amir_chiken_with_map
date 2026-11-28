import 'package:meatzo/features/auth/phone_login/domain/entities/auth_token_entities.dart';

class VerifyOtpResponseModel extends AuthResponseEntity {
  const VerifyOtpResponseModel({
    required super.token,
    required super.user,
    required super.hasError,
  });

  factory VerifyOtpResponseModel.fromJson(Map<String, dynamic> json) {
    return VerifyOtpResponseModel(
      token: json['token'] as String? ?? '',
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>? ?? {}),
      hasError: json['has_error'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': (user as UserModel).toJson(),
      'has_error': hasError,
    };
  }
}

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    super.name,
    required super.userType,
    super.email,
    super.emailVerifiedAt,
    required super.mobileNumber,
    super.altMobileNumber,
    super.totalRewardPoint,
    super.pincode,
    super.dealerBusinessName,
    super.dealerTaluka,
    super.dealerDistrict,
    super.dealerState,
    super.dealerPinCode,
    super.dealerCountry,
    super.dealerAddress,
    super.dealerBusinessEmail,
    super.dealerGstNo,
    super.fcmToken,
    super.twoFactorConfirmedAt,
    super.currentTeamId,
    super.profileImage,
    required super.userStatus,
    super.createdAt,
    super.updatedAt,
    super.countryCodeDigits,
    super.countryCode,
    super.city,
    super.cityPincode,
    super.profilePhotoUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String?,
      userType: json['user_type'] as String? ?? '',
      email: json['email'] as String?,
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.tryParse(json['email_verified_at'].toString())
          : null,
      mobileNumber: json['mobile_number'] as String? ?? '',
      altMobileNumber: json['alt_mobile_number']?.toString(),
      totalRewardPoint: json['total_reward_point'] is int
          ? json['total_reward_point'] as int
          : int.tryParse(json['total_reward_point']?.toString() ?? ''),
      pincode: json['pincode']?.toString(),
      dealerBusinessName: json['dealer_business_name']?.toString(),
      dealerTaluka: json['dealer_taluka']?.toString(),
      dealerDistrict: json['dealer_district']?.toString(),
      dealerState: json['dealer_state']?.toString(),
      dealerPinCode: json['dealer_pincode']?.toString(),
      dealerCountry: json['dealer_country']?.toString(),
      dealerAddress: json['dealer_address']?.toString(),
      dealerBusinessEmail: json['dealer_business_email']?.toString(),
      dealerGstNo: json['dealer_gst_no']?.toString(),
      fcmToken: json['fcm_token']?.toString(),
      twoFactorConfirmedAt: json['two_factor_confirmed_at'] != null
          ? DateTime.tryParse(json['two_factor_confirmed_at'].toString())
          : null,
      currentTeamId: json['current_team_id'] as int?,
      profileImage: json['profile_image']?.toString(),
      userStatus: json['user_status'] as int? ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString())
          : null,
      countryCodeDigits: json['country_code_digits']?.toString(),
      countryCode: json['country_code']?.toString(),
      city: json['city']?.toString(),
      cityPincode: json['city_pincode']?.toString(),
      profilePhotoUrl: json['profile_photo_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'user_type': userType,
      'email': email,
      'email_verified_at': emailVerifiedAt?.toIso8601String(),
      'mobile_number': mobileNumber,
      'alt_mobile_number': altMobileNumber,
      'total_reward_point': totalRewardPoint,
      'pincode': pincode,
      'dealer_business_name': dealerBusinessName,
      'dealer_taluka': dealerTaluka,
      'dealer_district': dealerDistrict,
      'dealer_state': dealerState,
      'dealer_pincode': dealerPinCode,
      'dealer_country': dealerCountry,
      'dealer_address': dealerAddress,
      'dealer_business_email': dealerBusinessEmail,
      'dealer_gst_no': dealerGstNo,
      'fcm_token': fcmToken,
      'two_factor_confirmed_at': twoFactorConfirmedAt?.toIso8601String(),
      'current_team_id': currentTeamId,
      'profile_image': profileImage,
      'user_status': userStatus,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'country_code_digits': countryCodeDigits,
      'country_code': countryCode,
      'city': city,
      'city_pincode': cityPincode,
      'profile_photo_url': profilePhotoUrl,
    };
  }
}
