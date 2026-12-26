import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../providers/products_provider.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/custom_button.dart';
import '../widgets/loading_error.dart';
import '../widgets/product_image.dart';
import '../widgets/product_text.dart';

class ProductDetailPage extends StatelessWidget {
  final String id;

  const ProductDetailPage({super.key, required this.id});

  void _addToCart(BuildContext context, Product product) {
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
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('details')),
        centerTitle: true,
        actions: const [CartIconButton()],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final product = provider.selectedProduct;
    final colors = Theme.of(context).colorScheme;

    if (provider.detailsHasError) {
      return LoadingError(onRetry: () => provider.loadProductById(id));
    }
    if (product == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SizedBox(
          height: 320,
          child: ProductImage(
            url: product.image,
            fallbackAsset: product.fallbackImage,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          productTitle(context, product),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          product.subtitle,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: colors.primary,
          ),
        ),
        if (product.quantity.isNotEmpty || product.categories.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (product.quantity.isNotEmpty)
                Chip(
                  label: Text('${context.tr('quantity')}: ${product.quantity}'),
                ),
              if (product.categories.isNotEmpty)
                Chip(
                  label: Text(
                    '${context.tr('categories')}: ${product.categories}',
                  ),
                ),
            ],
          ),
        ],
        const SizedBox(height: 20),
        Text(
          context.tr('description'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          productDescription(context, product),
          style: TextStyle(
            fontSize: 15,
            height: 1.6,
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 28),
        CustomButton(
          label: context.tr('add_to_cart'),
          onTap: () => _addToCart(context, product),
        ),
      ],
    );
  }
}
