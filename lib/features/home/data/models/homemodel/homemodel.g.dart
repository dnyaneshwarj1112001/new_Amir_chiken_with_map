// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homemodel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Homemodel _$HomemodelFromJson(Map<String, dynamic> json) => Homemodel(
      banners: (json['banners'] as List<dynamic>?)
          ?.map((e) => Banner.fromJson(e as Map<String, dynamic>))
          .toList(),
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
      shops: json['shops'] == null
          ? null
          : Shops.fromJson(json['shops'] as Map<String, dynamic>),
      hasError: json['hasError'] as bool?,
      pincode: json['pincode'] as String?,
      message: json['message'],
    );

Map<String, dynamic> _$HomemodelToJson(Homemodel instance) => <String, dynamic>{
      'banners': instance.banners,
      'categories': instance.categories,
      'shops': instance.shops,
      'hasError': instance.hasError,
      'pincode': instance.pincode,
      'message': instance.message,
    };
