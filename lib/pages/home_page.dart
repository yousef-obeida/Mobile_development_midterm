import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/products_provider.dart';
import '../widgets/app_logo.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/home_banner.dart';
import '../widgets/loading_error.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';
import 'settings_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openDetails(BuildContext context, Product product) {
    // Start the request for this id, then open the page.
    context.read<ProductsProvider>().loadProductById(product.id);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductDetailPage(id: product.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AppLogo(),
        titleSpacing: 20,
        actions: [
          const CartIconButton(),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            ),
          ),
        ],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final provider = context.watch<ProductsProvider>();

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.hasError) {
      return LoadingError(onRetry: provider.loadProducts);
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverToBoxAdapter(
            child: HomeBanner(productsCount: provider.products.length),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: provider.products.length,
            itemBuilder: (context, index) {
              final product = provider.products[index];
              return ProductCard(
                product: product,
                onTap: () => _openDetails(context, product),
              );
            },
          ),
        ),
      ],
    );
  }
}
