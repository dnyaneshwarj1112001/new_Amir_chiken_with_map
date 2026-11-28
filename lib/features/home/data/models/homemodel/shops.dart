import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meatzo/features/home/data/models/homemodel/ShopDetails.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';

import 'link.dart';

part 'shops.g.dart';

@JsonSerializable()
class Shops extends Equatable {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<ShopDetails>? data;
  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;
  final List<Link>? links;
  @JsonKey(name: 'next_page_url')
  final dynamic nextPageUrl;
  final String? path;
  @JsonKey(name: 'per_page')
  final int? perPage;
  @JsonKey(name: 'prev_page_url')
  final dynamic prevPageUrl;
  final int? to;
  final int? total;

  const Shops({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Shops.fromJson(Map<String, dynamic> json) => _$ShopsFromJson(json);

  Map<String, dynamic> toJson() => _$ShopsToJson(this);

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      currentPage,
      data,
      firstPageUrl,
      from,
      lastPage,
      lastPageUrl,
      links,
      nextPageUrl,
      path,
      perPage,
      prevPageUrl,
      to,
      total,
    ];
  }

  // data list ko convert karke List<ShopEntity> return karega
  List<ShopEntity> toEntity() {
    return data?.map((shop) => shop.toEntity()).toList() ?? [];
  }
}

