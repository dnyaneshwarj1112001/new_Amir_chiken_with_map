import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';

part 'banner.g.dart';

@JsonSerializable()
class Banner extends Equatable {
  @JsonKey(name: 'slider_id')
  final int? sliderId;
  @JsonKey(name: 'slider_name')
  final String? sliderName;
  @JsonKey(name: 'slider_img')
  final String? sliderImg;
  @JsonKey(name: 'slider_status')
  final int? sliderStatus;
  @JsonKey(name: 'slider_orderby')
  final int? sliderOrderby;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final String? image;

  const Banner({
    this.sliderId,
    this.sliderName,
    this.sliderImg,
    this.sliderStatus,
    this.sliderOrderby,
    this.createdAt,
    this.updatedAt,
    this.image,
  });

  factory Banner.fromJson(Map<String, dynamic> json) {
    return _$BannerFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BannerToJson(this);

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      sliderId,
      sliderName,
      sliderImg,
      sliderStatus,
      sliderOrderby,
      createdAt,
      updatedAt,
      image,
    ];
  }

  BannerEntity toEntity() {
    String finalImage = image ?? '';
    // if (finalImage.contains('10.0.2.2:8000')) {
    //   finalImage =
    //       finalImage.replaceFirst('http://10.0.2.2:8000', '192.168.1.5:8000');
    // }
    return BannerEntity(
        id: sliderId ?? 0, name: sliderName ?? "", image: finalImage);
  }
}
