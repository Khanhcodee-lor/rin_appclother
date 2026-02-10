import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/features/home/presentation/widgets/product_card.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

class BuildProductItem extends StatelessWidget {
  final ProductModel product;
  const BuildProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return ProductCard(
      product: product,
      onTap: () => context.push('/home/detail/${product.id}', extra: product),
    );
  }
}
