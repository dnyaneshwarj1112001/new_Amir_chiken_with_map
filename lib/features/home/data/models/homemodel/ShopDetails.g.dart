// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ShopDetails.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopDetails _$ShopDetailsFromJson(Map<String, dynamic> json) => ShopDetails(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      ownerName: json['owner_name'] as String?,
      image: json['image'] as String?,
      address: json['address'] as String?,
      pincode: json['pincode'] as String?,
      email: json['email'] as String?,
      opensAt: json['opens_at'] as String?,
      closesAt: json['closes_at'] as String?,
      bankName: json['bank_name'],
      accountNo: json['account_no'],
      ifscCode: json['ifsc_code'],
      chequePic: json['cheque_pic'],
      fssaiCertificate: json['fssai_certificate'],
      lat: json['lat'] as String?,
      lng: json['lng'] as String?,
      fcmToken: json['fcm_token'] as String?,
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      shopStatus: json['shop_status'] as String?,
      ratings: json['ratings'] as List<dynamic>?,
    );

Map<String, dynamic> _$ShopDetailsToJson(ShopDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'owner_name': instance.ownerName,
      'image': instance.image,
      'address': instance.address,
      'pincode': instance.pincode,
      'email': instance.email,
      'opens_at': instance.opensAt,
      'closes_at': instance.closesAt,
      'bank_name': instance.bankName,
      'account_no': instance.accountNo,
      'ifsc_code': instance.ifscCode,
      'cheque_pic': instance.chequePic,
      'fssai_certificate': instance.fssaiCertificate,
      'lat': instance.lat,
      'lng': instance.lng,
      'fcm_token': instance.fcmToken,
      'deleted_at': instance.deletedAt,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'shop_status': instance.shopStatus,
      'ratings': instance.ratings,
    };
