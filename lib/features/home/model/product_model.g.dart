// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductModelImpl _$$ProductModelImplFromJson(Map<String, dynamic> json) =>
    _$ProductModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      oldPrice: (json['oldPrice'] as num?)?.toDouble(),
      weight: json['weight'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: (json['reviewCount'] as num).toInt(),
      imageUrl: json['imageUrl'] as String,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      isFavorite: json['isFavorite'] as bool? ?? false,
      stockCount: (json['stockCount'] as num?)?.toInt() ?? 0,
      categoryId: json['categoryId'] as String?,
      isAvailable: json['isAvailable'] as bool? ?? true,
    );

Map<String, dynamic> _$$ProductModelImplToJson(_$ProductModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'oldPrice': instance.oldPrice,
      'weight': instance.weight,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'imageUrl': instance.imageUrl,
      'quantity': instance.quantity,
      'isFavorite': instance.isFavorite,
      'stockCount': instance.stockCount,
      'categoryId': instance.categoryId,
      'isAvailable': instance.isAvailable,
    };
