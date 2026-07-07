import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required String id,
    required String name,
    required String description,
    required double price,
    double? oldPrice,
    required String weight,
    required double rating,
    required int reviewCount,
    required String imageUrl,

    @Default(1) int quantity,
    @Default(false) bool isFavorite,

    @Default(0) int stockCount,
    String? categoryId,
    @Default(true) bool isAvailable,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}
