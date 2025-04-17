import 'package:aman_mobile/src/features/store/data/models/category_model.dart';

class ProductModel {
  final String id;
  final String name;
  final String description;
  final num price;
  final bool isOfferActive;
  final List<String> images;
  final String thumbnail;
  final num stock;
  final num returnPolicy;
  final String categoryId;
  final bool isActive;
  final num sold;
  final List<AttributeModel> attributes;
  final CategoryModel? category;
  final SubcategoryModel? subcategory;
  final num averageRating;
  final num oneStar;
  final num twoStar;
  final num threeStar;
  final num fourStar;
  final num fiveStar;
  int count;

  ProductModel({
    this.id = '',
    this.name = '',
    this.description = '',
    this.price = 0,
    this.isOfferActive = false,
    this.images = const [],
    this.thumbnail = '',
    this.stock = 0,
    this.returnPolicy = 0,
    this.categoryId = '',
    this.isActive = false,
    this.sold = 0,
    this.attributes = const [],
    this.category,
    this.subcategory,
    this.averageRating = 0,
    this.oneStar = 0,
    this.twoStar = 0,
    this.threeStar = 0,
    this.fourStar = 0,
    this.fiveStar = 0,
    this.count = 0,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      isOfferActive: json['isOfferActive'] ?? false,
      images: json['images'] != null ? List<String>.from(json['images']) : [],
      thumbnail: json['thumbnail'] ?? '',
      stock: json['stock'] ?? 0,
      returnPolicy: json['returnPolicy'] ?? 0,
      categoryId: json['categoryId'] ?? '',
      isActive: json['isActive'] ?? false,
      sold: json['sold'] ?? 0,
      attributes: json['attributes'] != null
          ? (json['attributes'] as List)
              .map((e) => AttributeModel.fromJson(e))
              .toList()
          : [],
      category: CategoryModel.fromJson(json['category'] ?? {}),
      subcategory: json['subcategory'] is! String
          ? SubcategoryModel.fromJson(json['subcategory'] ?? {})
          : null,
      averageRating: json['averageRating'] ?? 0,
      oneStar: json['oneStar'] ?? 0,
      twoStar: json['twoStar'] ?? 0,
      threeStar: json['threeStar'] ?? 0,
      fourStar: json['fourStar'] ?? 0,
      fiveStar: json['fiveStar'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
        'description': description,
        'price': price,
        'isOfferActive': isOfferActive,
        'images': images,
        'thumbnail': thumbnail,
        'stock': stock,
        'returnPolicy': returnPolicy,
        'categoryId': categoryId,
        'isActive': isActive,
        'sold': sold,
        'attributes': attributes.map((e) => e.toJson()).toList(),
        'category': category?.toJson() ?? {},
        'subcategory': subcategory?.toJson() ?? {},
        'averageRating': averageRating,
        'oneStar': oneStar,
        'twoStar': twoStar,
        'threeStar': threeStar,
        'fourStar': fourStar,
        'fiveStar': fiveStar,
      };
}

class AttributeModel {
  final String name;
  final List<String> values;

  AttributeModel({
    required this.name,
    required this.values,
  });

  factory AttributeModel.fromJson(Map<String, dynamic> json) {
    return AttributeModel(
      name: json['name'],
      values: json['values'] != null ? List<String>.from(json['values']) : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'values': values,
      };
}
