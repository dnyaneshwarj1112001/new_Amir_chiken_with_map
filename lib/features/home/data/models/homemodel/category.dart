import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';

part 'category.g.dart';

@JsonSerializable()
class Category extends Equatable {
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @JsonKey(name: 'category_name')
  final String? categoryName;
  @JsonKey(name: 'category_img')
  final String? categoryImg;
  @JsonKey(name: 'category_status')
  final int? categoryStatus;
  @JsonKey(name: 'category_orderby')
  final int? categoryOrderby;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final String? image;

  const Category({
    this.categoryId,
    this.categoryName,
    this.categoryImg,
    this.categoryStatus,
    this.categoryOrderby,
    this.createdAt,
    this.updatedAt,
    this.image,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return _$CategoryFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CategoryToJson(this);

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      categoryId,
      categoryName,
      categoryImg,
      categoryStatus,
      categoryOrderby,
      createdAt,
      updatedAt,
      image,
    ];
  }

// In Category model
// Live domain ko local emulator URL mein badlein
  CategoryEntity toEntity() {
    String finalImage = image ?? '';
    if (finalImage.contains('10.0.2.2:8000')) {
      finalImage = finalImage.replaceFirst(
        'https://meatzo.com',
        'http://10.0.2.2:8000',
      );
    }

    return CategoryEntity(
      id: categoryId ?? 0,
      name: categoryName ?? "",
      image: finalImage,
    );
  }
}
