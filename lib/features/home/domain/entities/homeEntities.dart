import 'package:equatable/equatable.dart';

class HomeEntity extends Equatable {
  final List<BannerEntity> banners; 
  final List<CategoryEntity> categories;
  final List<ShopEntity> shops;
  final int currentPage;
  final int lastPage;
  final String pincode;

  const HomeEntity({
    this.banners = const [],
    this.categories = const [],
    this.shops = const [],
    this.currentPage = 1,
    this.lastPage = 1,
    this.pincode = '',
  });

  HomeEntity copyWith({
    List<BannerEntity>? banners,
    List<CategoryEntity>? categories,
    List<ShopEntity>? shops,
    int? currentPage,
    int? lastPage,
    String? pincode,
  }) {
    return HomeEntity(
      banners: banners ?? this.banners,
      categories: categories ?? this.categories,
      shops: shops ?? this.shops,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      pincode: pincode ?? this.pincode,
    );
  }

  @override
  List<Object?> get props => [
        banners,
        categories,
        shops,
        currentPage,
        lastPage,
        pincode,
      ];
}

class BannerEntity extends Equatable {
  final int id;
  final String name;
  final String image;

  const BannerEntity({
    required this.id,
    required this.name,
    required this.image,
  });

  BannerEntity copyWith({
    int? id,
    String? name,
    String? image,
  }) {
    return BannerEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
    );
  }

  @override
  List<Object?> get props => [id, name, image];
}

class CategoryEntity extends Equatable {
  final int id;
  final String name;
  final String image;

  const CategoryEntity({
    required this.id,
    required this.name,
    required this.image,
  });

  CategoryEntity copyWith({
    int? id,
    String? name,
    String? image,
  }) {
    return CategoryEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
    );
  }

  @override
  List<Object?> get props => [id, name, image];
}

class ShopEntity extends Equatable {
  final int id;
  final String name;
  final String ownerName;
  final String image;
  final String address;
  final String pincode;
  final String opensAt;
  final String closesAt;
  final String shopStatus;

  const ShopEntity({
    required this.id,
    required this.name,
    required this.ownerName,
    required this.image,
    required this.address,
    required this.pincode,
    required this.opensAt,
    required this.closesAt,
    required this.shopStatus,
  });

  ShopEntity copyWith({
    int? id,
    String? name,
    String? ownerName,
    String? image,
    String? address,
    String? pincode,
    String? opensAt,
    String? closesAt,
    String? shopStatus,
  }) {
    return ShopEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      ownerName: ownerName ?? this.ownerName,
      image: image ?? this.image,
      address: address ?? this.address,
      pincode: pincode ?? this.pincode,
      opensAt: opensAt ?? this.opensAt,
      closesAt: closesAt ?? this.closesAt,
      shopStatus: shopStatus ?? this.shopStatus,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        ownerName,
        image,
        address,
        pincode,
        opensAt,
        closesAt,
        shopStatus,
      ];

      
}
