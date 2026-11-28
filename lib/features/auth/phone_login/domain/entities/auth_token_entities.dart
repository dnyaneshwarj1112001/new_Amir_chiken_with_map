class AuthResponseEntity {
  final String token;
  final UserEntity? user;
  final bool hasError;

  const AuthResponseEntity({
    required this.token,
    this.user,
    required this.hasError,
  });
}

class UserEntity {
  final int id;
  final String? name;
  final String userType;
  final String? email;
  final DateTime? emailVerifiedAt;
  final String mobileNumber;
  final String? altMobileNumber;
  final int? totalRewardPoint;
  final String? pincode;
  final String? dealerBusinessName;
  final String? dealerTaluka;
  final String? dealerDistrict;
  final String? dealerState;
  final String? dealerPinCode;
  final String? dealerCountry;
  final String? dealerAddress;
  final String? dealerBusinessEmail;
  final String? dealerGstNo;
  final String? fcmToken;
  final DateTime? twoFactorConfirmedAt;
  final int? currentTeamId;
  final String? profileImage;
  final int userStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? countryCodeDigits;
  final String? countryCode;
  final String? city;
  final String? cityPincode;
  final String? profilePhotoUrl;

  const UserEntity({
    required this.id,
    this.name,
    required this.userType,
    this.email,
    this.emailVerifiedAt,
    required this.mobileNumber,
    this.altMobileNumber,
    this.totalRewardPoint,
    this.pincode,
    this.dealerBusinessName,
    this.dealerTaluka,
    this.dealerDistrict,
    this.dealerState,
    this.dealerPinCode,
    this.dealerCountry,
    this.dealerAddress,
    this.dealerBusinessEmail,
    this.dealerGstNo,
    this.fcmToken,
    this.twoFactorConfirmedAt,
    this.currentTeamId,
    this.profileImage,
    required this.userStatus,
    this.createdAt,
    this.updatedAt,
    this.countryCodeDigits,
    this.countryCode,
    this.city,
    this.cityPincode,
    this.profilePhotoUrl,
  });
}
