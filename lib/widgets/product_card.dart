import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';
import 'product_image.dart';
import 'product_text.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  void _addToCart(BuildContext context) {
    context.read<CartProvider>().addToCart(product);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(context.tr('added_to_cart')),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final quantityInCart = context.watch<CartProvider>().quantityOf(product.id);
    final colors = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ProductImage(
              url: product.image,
              fallbackAsset: product.fallbackImage,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            productTitle(context, product),
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  product.subtitle,
                  style: TextStyle(
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              IconButton.filledTonal(
                visualDensity: VisualDensity.compact,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                padding: EdgeInsets.zero,
                tooltip: context.tr('add_to_cart'),
                onPressed: () => _addToCart(context),
                icon: quantityInCart > 0
                    ? Text(
                        '$quantityInCart',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: colors.primary,
                        ),
                      )
                    : Icon(
                        Icons.add_shopping_cart_rounded,
                        size: 16,
                        color: colors.primary,
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
