// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductSizeImpl _$$ProductSizeImplFromJson(Map<String, dynamic> json) =>
    _$ProductSizeImpl(
      size: json['size'] as String,
      stock: (json['stock'] as num).toInt(),
      suggestion: json['suggestion'] as String? ?? '',
    );

Map<String, dynamic> _$$ProductSizeImplToJson(_$ProductSizeImpl instance) =>
    <String, dynamic>{
      'size': instance.size,
      'stock': instance.stock,
      'suggestion': instance.suggestion,
    };

_$ProductModelImpl _$$ProductModelImplFromJson(
  Map<String, dynamic> json,
) => _$ProductModelImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  quantity: (json['quantity'] as num?)?.toInt() ?? 0,
  price: const StringToDoubleConverter().fromJson(json['price']),
  originalPrice: const StringToDoubleConverter().fromJson(
    json['originalPrice'],
  ),
  imageUrl: json['imageUrl'] as String? ?? '',
  images:
      (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  status: json['status'] as String? ?? 'active',
  category: json['category'] as String? ?? 'Khác',
  subCategory: json['subCategory'] as String? ?? 'Khác',
  colors:
      (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  sizeList:
      (json['sizeList'] as List<dynamic>?)
          ?.map((e) => ProductSize.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  totalStock: (json['totalStock'] as num?)?.toInt() ?? 0,
  sizeGuideUrl: json['sizeGuideUrl'] as String? ?? '',
  isBanner: json['isBanner'] as bool? ?? false,
  isRecommended: json['isRecommended'] as bool? ?? false,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$ProductModelImplToJson(_$ProductModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'quantity': instance.quantity,
      'price': const StringToDoubleConverter().toJson(instance.price),
      'originalPrice': _$JsonConverterToJson<dynamic, double>(
        instance.originalPrice,
        const StringToDoubleConverter().toJson,
      ),
      'imageUrl': instance.imageUrl,
      'images': instance.images,
      'status': instance.status,
      'category': instance.category,
      'subCategory': instance.subCategory,
      'colors': instance.colors,
      'sizeList': instance.sizeList,
      'totalStock': instance.totalStock,
      'sizeGuideUrl': instance.sizeGuideUrl,
      'isBanner': instance.isBanner,
      'isRecommended': instance.isRecommended,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
