import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart'; // Import your entity

part 'ShopDetails.g.dart';

@JsonSerializable()
class ShopDetails extends Equatable {
  final int? id;
  final String? name;
  @JsonKey(name: 'owner_name')
  final String? ownerName;
  final String? image;
  final String? address;
  final String? pincode;
  final String? email;
  @JsonKey(name: 'opens_at')
  final String? opensAt;
  @JsonKey(name: 'closes_at')
  final String? closesAt;
  @JsonKey(name: 'bank_name')
  final dynamic bankName;
  @JsonKey(name: 'account_no')
  final dynamic accountNo;
  @JsonKey(name: 'ifsc_code')
  final dynamic ifscCode;
  @JsonKey(name: 'cheque_pic')
  final dynamic chequePic;
  @JsonKey(name: 'fssai_certificate')
  final dynamic fssaiCertificate;
  final String? lat;
  final String? lng;
  @JsonKey(name: 'fcm_token')
  final String? fcmToken;
  @JsonKey(name: 'deleted_at')
  final dynamic deletedAt;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @JsonKey(name: 'shop_status')
  final String? shopStatus;
  final List<dynamic>? ratings;

  const ShopDetails({
    this.id,
    this.name,
    this.ownerName,
    this.image,
    this.address,
    this.pincode,
    this.email,
    this.opensAt,
    this.closesAt,
    this.bankName,
    this.accountNo,
    this.ifscCode,
    this.chequePic,
    this.fssaiCertificate,
    this.lat,
    this.lng,
    this.fcmToken,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.shopStatus,
    this.ratings,
  });

  factory ShopDetails.fromJson(Map<String, dynamic> json) => _$ShopDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ShopDetailsToJson(this);

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      id,
      name,
      ownerName,
      image,
      address,
      pincode,
      email,
      opensAt,
      closesAt,
      bankName,
      accountNo,
      ifscCode,
      chequePic,
      fssaiCertificate,
      lat,
      lng,
      fcmToken,
      deletedAt,
      createdAt,
      updatedAt,
      shopStatus,
      ratings,
    ];
  }

  ShopEntity toEntity() {
    return ShopEntity(
      id: id ?? 0,
      name: name ?? '',
      ownerName: ownerName ?? '',
      image: image ?? '',
      address: address ?? '',
      pincode: pincode ?? '',
      opensAt: opensAt ?? '',
      closesAt: closesAt ?? '',
      shopStatus: shopStatus ?? '',
    );
  }
}