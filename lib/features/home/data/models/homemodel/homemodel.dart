import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';

import 'banner.dart';
import 'category.dart';
import 'shops.dart';

part 'homemodel.g.dart';

@JsonSerializable()
class Homemodel extends Equatable {
  final List<Banner>? banners;
  final List<Category>? categories;
  final Shops? shops;
  final bool? hasError;
  final String? pincode;
  final dynamic message;

  const Homemodel({
    this.banners,
    this.categories,
    this.shops,
    this.hasError,
    this.pincode,
    this.message,
  });

  factory Homemodel.fromJson(Map<String, dynamic> json) {
    return _$HomemodelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HomemodelToJson(this);

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      banners,
      categories,
      shops,
      hasError,
      pincode,
      message,
    ];
  }

  HomeEntity toEntity() {
    return HomeEntity(
      banners: banners?.map((b) => b.toEntity()).toList() ?? [],
      categories: categories?.map((c) => c.toEntity()).toList() ?? [],
      shops: shops?.data?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}
