// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Banner _$BannerFromJson(Map<String, dynamic> json) => Banner(
      sliderId: (json['slider_id'] as num?)?.toInt(),
      sliderName: json['slider_name'] as String?,
      sliderImg: json['slider_img'] as String?,
      sliderStatus: (json['slider_status'] as num?)?.toInt(),
      sliderOrderby: (json['slider_orderby'] as num?)?.toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      image: json['image'] as String?,
    );

Map<String, dynamic> _$BannerToJson(Banner instance) => <String, dynamic>{
      'slider_id': instance.sliderId,
      'slider_name': instance.sliderName,
      'slider_img': instance.sliderImg,
      'slider_status': instance.sliderStatus,
      'slider_orderby': instance.sliderOrderby,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'image': instance.image,
    };
