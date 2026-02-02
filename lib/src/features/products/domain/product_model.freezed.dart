// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProductSize _$ProductSizeFromJson(Map<String, dynamic> json) {
  return _ProductSize.fromJson(json);
}

/// @nodoc
mixin _$ProductSize {
  String get size =>
      throw _privateConstructorUsedError; // Tên size: S, M, L, 29, 30...
  int get stock =>
      throw _privateConstructorUsedError; // Tồn kho của riêng size này
  String get suggestion => throw _privateConstructorUsedError;

  /// Serializes this ProductSize to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProductSize
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductSizeCopyWith<ProductSize> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductSizeCopyWith<$Res> {
  factory $ProductSizeCopyWith(
    ProductSize value,
    $Res Function(ProductSize) then,
  ) = _$ProductSizeCopyWithImpl<$Res, ProductSize>;
  @useResult
  $Res call({String size, int stock, String suggestion});
}

/// @nodoc
class _$ProductSizeCopyWithImpl<$Res, $Val extends ProductSize>
    implements $ProductSizeCopyWith<$Res> {
  _$ProductSizeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductSize
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? size = null,
    Object? stock = null,
    Object? suggestion = null,
  }) {
    return _then(
      _value.copyWith(
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as String,
            stock: null == stock
                ? _value.stock
                : stock // ignore: cast_nullable_to_non_nullable
                      as int,
            suggestion: null == suggestion
                ? _value.suggestion
                : suggestion // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProductSizeImplCopyWith<$Res>
    implements $ProductSizeCopyWith<$Res> {
  factory _$$ProductSizeImplCopyWith(
    _$ProductSizeImpl value,
    $Res Function(_$ProductSizeImpl) then,
  ) = __$$ProductSizeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String size, int stock, String suggestion});
}

/// @nodoc
class __$$ProductSizeImplCopyWithImpl<$Res>
    extends _$ProductSizeCopyWithImpl<$Res, _$ProductSizeImpl>
    implements _$$ProductSizeImplCopyWith<$Res> {
  __$$ProductSizeImplCopyWithImpl(
    _$ProductSizeImpl _value,
    $Res Function(_$ProductSizeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProductSize
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? size = null,
    Object? stock = null,
    Object? suggestion = null,
  }) {
    return _then(
      _$ProductSizeImpl(
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as String,
        stock: null == stock
            ? _value.stock
            : stock // ignore: cast_nullable_to_non_nullable
                  as int,
        suggestion: null == suggestion
            ? _value.suggestion
            : suggestion // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductSizeImpl implements _ProductSize {
  const _$ProductSizeImpl({
    required this.size,
    required this.stock,
    this.suggestion = '',
  });

  factory _$ProductSizeImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductSizeImplFromJson(json);

  @override
  final String size;
  // Tên size: S, M, L, 29, 30...
  @override
  final int stock;
  // Tồn kho của riêng size này
  @override
  @JsonKey()
  final String suggestion;

  @override
  String toString() {
    return 'ProductSize(size: $size, stock: $stock, suggestion: $suggestion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductSizeImpl &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.suggestion, suggestion) ||
                other.suggestion == suggestion));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, size, stock, suggestion);

  /// Create a copy of ProductSize
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductSizeImplCopyWith<_$ProductSizeImpl> get copyWith =>
      __$$ProductSizeImplCopyWithImpl<_$ProductSizeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductSizeImplToJson(this);
  }
}

abstract class _ProductSize implements ProductSize {
  const factory _ProductSize({
    required final String size,
    required final int stock,
    final String suggestion,
  }) = _$ProductSizeImpl;

  factory _ProductSize.fromJson(Map<String, dynamic> json) =
      _$ProductSizeImpl.fromJson;

  @override
  String get size; // Tên size: S, M, L, 29, 30...
  @override
  int get stock; // Tồn kho của riêng size này
  @override
  String get suggestion;

  /// Create a copy of ProductSize
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductSizeImplCopyWith<_$ProductSizeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) {
  return _ProductModel.fromJson(json);
}

/// @nodoc
mixin _$ProductModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError; // giá bán
  @StringToDoubleConverter()
  double get price => throw _privateConstructorUsedError; // giá gốc
  @StringToDoubleConverter()
  double? get originalPrice => throw _privateConstructorUsedError; // ảnh chính
  String get imageUrl => throw _privateConstructorUsedError; // ảnh list sp
  List<String> get images => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError; // active/inactive
  // --- CÁC TRƯỜNG MỚI CHO PHÂN LOẠI ---
  String get category =>
      throw _privateConstructorUsedError; // Cấp 1: Áo, Quần...
  String get subCategory =>
      throw _privateConstructorUsedError; // Cấp 2: Áo Polo, Quần Jean...
  // color
  List<String> get colors =>
      throw _privateConstructorUsedError; // --- CÁC TRƯỜNG MỚI CHO SIZE & TỒN KHO ---
  List<ProductSize> get sizeList =>
      throw _privateConstructorUsedError; // Danh sách các size
  int get totalStock =>
      throw _privateConstructorUsedError; // Tổng tồn kho (Sẽ tự cộng dồn từ sizeList)
  // image size
  String get sizeGuideUrl =>
      throw _privateConstructorUsedError; // Sản phẩm đưa lên banner
  bool get isBanner =>
      throw _privateConstructorUsedError; // Sản phẩm có hot hay không
  bool get isRecommended => throw _privateConstructorUsedError; // time
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ProductModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductModelCopyWith<ProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductModelCopyWith<$Res> {
  factory $ProductModelCopyWith(
    ProductModel value,
    $Res Function(ProductModel) then,
  ) = _$ProductModelCopyWithImpl<$Res, ProductModel>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    int quantity,
    @StringToDoubleConverter() double price,
    @StringToDoubleConverter() double? originalPrice,
    String imageUrl,
    List<String> images,
    String status,
    String category,
    String subCategory,
    List<String> colors,
    List<ProductSize> sizeList,
    int totalStock,
    String sizeGuideUrl,
    bool isBanner,
    bool isRecommended,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$ProductModelCopyWithImpl<$Res, $Val extends ProductModel>
    implements $ProductModelCopyWith<$Res> {
  _$ProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? quantity = null,
    Object? price = null,
    Object? originalPrice = freezed,
    Object? imageUrl = null,
    Object? images = null,
    Object? status = null,
    Object? category = null,
    Object? subCategory = null,
    Object? colors = null,
    Object? sizeList = null,
    Object? totalStock = null,
    Object? sizeGuideUrl = null,
    Object? isBanner = null,
    Object? isRecommended = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            originalPrice: freezed == originalPrice
                ? _value.originalPrice
                : originalPrice // ignore: cast_nullable_to_non_nullable
                      as double?,
            imageUrl: null == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            images: null == images
                ? _value.images
                : images // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            subCategory: null == subCategory
                ? _value.subCategory
                : subCategory // ignore: cast_nullable_to_non_nullable
                      as String,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            sizeList: null == sizeList
                ? _value.sizeList
                : sizeList // ignore: cast_nullable_to_non_nullable
                      as List<ProductSize>,
            totalStock: null == totalStock
                ? _value.totalStock
                : totalStock // ignore: cast_nullable_to_non_nullable
                      as int,
            sizeGuideUrl: null == sizeGuideUrl
                ? _value.sizeGuideUrl
                : sizeGuideUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            isBanner: null == isBanner
                ? _value.isBanner
                : isBanner // ignore: cast_nullable_to_non_nullable
                      as bool,
            isRecommended: null == isRecommended
                ? _value.isRecommended
                : isRecommended // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProductModelImplCopyWith<$Res>
    implements $ProductModelCopyWith<$Res> {
  factory _$$ProductModelImplCopyWith(
    _$ProductModelImpl value,
    $Res Function(_$ProductModelImpl) then,
  ) = __$$ProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    int quantity,
    @StringToDoubleConverter() double price,
    @StringToDoubleConverter() double? originalPrice,
    String imageUrl,
    List<String> images,
    String status,
    String category,
    String subCategory,
    List<String> colors,
    List<ProductSize> sizeList,
    int totalStock,
    String sizeGuideUrl,
    bool isBanner,
    bool isRecommended,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ProductModelImplCopyWithImpl<$Res>
    extends _$ProductModelCopyWithImpl<$Res, _$ProductModelImpl>
    implements _$$ProductModelImplCopyWith<$Res> {
  __$$ProductModelImplCopyWithImpl(
    _$ProductModelImpl _value,
    $Res Function(_$ProductModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? quantity = null,
    Object? price = null,
    Object? originalPrice = freezed,
    Object? imageUrl = null,
    Object? images = null,
    Object? status = null,
    Object? category = null,
    Object? subCategory = null,
    Object? colors = null,
    Object? sizeList = null,
    Object? totalStock = null,
    Object? sizeGuideUrl = null,
    Object? isBanner = null,
    Object? isRecommended = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ProductModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        originalPrice: freezed == originalPrice
            ? _value.originalPrice
            : originalPrice // ignore: cast_nullable_to_non_nullable
                  as double?,
        imageUrl: null == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        images: null == images
            ? _value._images
            : images // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        subCategory: null == subCategory
            ? _value.subCategory
            : subCategory // ignore: cast_nullable_to_non_nullable
                  as String,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        sizeList: null == sizeList
            ? _value._sizeList
            : sizeList // ignore: cast_nullable_to_non_nullable
                  as List<ProductSize>,
        totalStock: null == totalStock
            ? _value.totalStock
            : totalStock // ignore: cast_nullable_to_non_nullable
                  as int,
        sizeGuideUrl: null == sizeGuideUrl
            ? _value.sizeGuideUrl
            : sizeGuideUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        isBanner: null == isBanner
            ? _value.isBanner
            : isBanner // ignore: cast_nullable_to_non_nullable
                  as bool,
        isRecommended: null == isRecommended
            ? _value.isRecommended
            : isRecommended // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductModelImpl extends _ProductModel {
  const _$ProductModelImpl({
    required this.id,
    required this.name,
    required this.description,
    this.quantity = 0,
    @StringToDoubleConverter() required this.price,
    @StringToDoubleConverter() this.originalPrice,
    this.imageUrl = '',
    final List<String> images = const [],
    this.status = 'active',
    this.category = 'Khác',
    this.subCategory = 'Khác',
    final List<String> colors = const [],
    final List<ProductSize> sizeList = const [],
    this.totalStock = 0,
    this.sizeGuideUrl = '',
    this.isBanner = false,
    this.isRecommended = false,
    this.createdAt,
    this.updatedAt,
  }) : _images = images,
       _colors = colors,
       _sizeList = sizeList,
       super._();

  factory _$ProductModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey()
  final int quantity;
  // giá bán
  @override
  @StringToDoubleConverter()
  final double price;
  // giá gốc
  @override
  @StringToDoubleConverter()
  final double? originalPrice;
  // ảnh chính
  @override
  @JsonKey()
  final String imageUrl;
  // ảnh list sp
  final List<String> _images;
  // ảnh list sp
  @override
  @JsonKey()
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  @JsonKey()
  final String status;
  // active/inactive
  // --- CÁC TRƯỜNG MỚI CHO PHÂN LOẠI ---
  @override
  @JsonKey()
  final String category;
  // Cấp 1: Áo, Quần...
  @override
  @JsonKey()
  final String subCategory;
  // Cấp 2: Áo Polo, Quần Jean...
  // color
  final List<String> _colors;
  // Cấp 2: Áo Polo, Quần Jean...
  // color
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  // --- CÁC TRƯỜNG MỚI CHO SIZE & TỒN KHO ---
  final List<ProductSize> _sizeList;
  // --- CÁC TRƯỜNG MỚI CHO SIZE & TỒN KHO ---
  @override
  @JsonKey()
  List<ProductSize> get sizeList {
    if (_sizeList is EqualUnmodifiableListView) return _sizeList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sizeList);
  }

  // Danh sách các size
  @override
  @JsonKey()
  final int totalStock;
  // Tổng tồn kho (Sẽ tự cộng dồn từ sizeList)
  // image size
  @override
  @JsonKey()
  final String sizeGuideUrl;
  // Sản phẩm đưa lên banner
  @override
  @JsonKey()
  final bool isBanner;
  // Sản phẩm có hot hay không
  @override
  @JsonKey()
  final bool isRecommended;
  // time
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ProductModel(id: $id, name: $name, description: $description, quantity: $quantity, price: $price, originalPrice: $originalPrice, imageUrl: $imageUrl, images: $images, status: $status, category: $category, subCategory: $subCategory, colors: $colors, sizeList: $sizeList, totalStock: $totalStock, sizeGuideUrl: $sizeGuideUrl, isBanner: $isBanner, isRecommended: $isRecommended, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.originalPrice, originalPrice) ||
                other.originalPrice == originalPrice) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.subCategory, subCategory) ||
                other.subCategory == subCategory) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            const DeepCollectionEquality().equals(other._sizeList, _sizeList) &&
            (identical(other.totalStock, totalStock) ||
                other.totalStock == totalStock) &&
            (identical(other.sizeGuideUrl, sizeGuideUrl) ||
                other.sizeGuideUrl == sizeGuideUrl) &&
            (identical(other.isBanner, isBanner) ||
                other.isBanner == isBanner) &&
            (identical(other.isRecommended, isRecommended) ||
                other.isRecommended == isRecommended) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    description,
    quantity,
    price,
    originalPrice,
    imageUrl,
    const DeepCollectionEquality().hash(_images),
    status,
    category,
    subCategory,
    const DeepCollectionEquality().hash(_colors),
    const DeepCollectionEquality().hash(_sizeList),
    totalStock,
    sizeGuideUrl,
    isBanner,
    isRecommended,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      __$$ProductModelImplCopyWithImpl<_$ProductModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductModelImplToJson(this);
  }
}

abstract class _ProductModel extends ProductModel {
  const factory _ProductModel({
    required final String id,
    required final String name,
    required final String description,
    final int quantity,
    @StringToDoubleConverter() required final double price,
    @StringToDoubleConverter() final double? originalPrice,
    final String imageUrl,
    final List<String> images,
    final String status,
    final String category,
    final String subCategory,
    final List<String> colors,
    final List<ProductSize> sizeList,
    final int totalStock,
    final String sizeGuideUrl,
    final bool isBanner,
    final bool isRecommended,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$ProductModelImpl;
  const _ProductModel._() : super._();

  factory _ProductModel.fromJson(Map<String, dynamic> json) =
      _$ProductModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  int get quantity; // giá bán
  @override
  @StringToDoubleConverter()
  double get price; // giá gốc
  @override
  @StringToDoubleConverter()
  double? get originalPrice; // ảnh chính
  @override
  String get imageUrl; // ảnh list sp
  @override
  List<String> get images;
  @override
  String get status; // active/inactive
  // --- CÁC TRƯỜNG MỚI CHO PHÂN LOẠI ---
  @override
  String get category; // Cấp 1: Áo, Quần...
  @override
  String get subCategory; // Cấp 2: Áo Polo, Quần Jean...
  // color
  @override
  List<String> get colors; // --- CÁC TRƯỜNG MỚI CHO SIZE & TỒN KHO ---
  @override
  List<ProductSize> get sizeList; // Danh sách các size
  @override
  int get totalStock; // Tổng tồn kho (Sẽ tự cộng dồn từ sizeList)
  // image size
  @override
  String get sizeGuideUrl; // Sản phẩm đưa lên banner
  @override
  bool get isBanner; // Sản phẩm có hot hay không
  @override
  bool get isRecommended; // time
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of ProductModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
