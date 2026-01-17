// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$productsStreamHash() => r'90f52bb075a13baaa7b5f55292b85af5efb8a17a';

/// See also [productsStream].
@ProviderFor(productsStream)
final productsStreamProvider =
    AutoDisposeStreamProvider<List<ProductModel>>.internal(
      productsStream,
      name: r'productsStreamProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$productsStreamHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ProductsStreamRef = AutoDisposeStreamProviderRef<List<ProductModel>>;
String _$productsControllerHash() =>
    r'58e084d94ea64b35bfb4bc0b04544e86da7ff506';

/// See also [ProductsController].
@ProviderFor(ProductsController)
final productsControllerProvider =
    AutoDisposeAsyncNotifierProvider<ProductsController, void>.internal(
      ProductsController.new,
      name: r'productsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$productsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ProductsController = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
