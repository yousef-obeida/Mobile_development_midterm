import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import 'settings_page.dart';
import 'product_detail_page.dart';
import '../widgets/product_card.dart';

class Product {
  final String nameKey;
  final String price;
  final String descriptionKey;
  final IconData icon;
  final String image;

  const Product({
    required this.nameKey,
    required this.price,
    required this.descriptionKey,
    required this.icon,
    required this.image,
  });
}

const List<Product> products = [
  Product(
    nameKey: 'vitamin_c',
    price: '\$8.99',
    descriptionKey: 'vitamin_c_desc',
    icon: Icons.medication_outlined,
    image: 'assets/images/tablets.jpg',
  ),
  Product(
    nameKey: 'daily_multivitamin',
    price: '\$12.50',
    descriptionKey: 'daily_multivitamin_desc',
    icon: Icons.local_pharmacy_outlined,
    image: 'assets/images/capsules.jpg',
  ),
  Product(
    nameKey: 'first_aid_kit',
    price: '\$15.99',
    descriptionKey: 'first_aid_kit_desc',
    icon: Icons.medical_services_outlined,
    image: 'assets/images/medkit.jpg',
  ),
  Product(
    nameKey: 'hand_sanitizer',
    price: '\$4.50',
    descriptionKey: 'hand_sanitizer_desc',
    icon: Icons.sanitizer_outlined,
    image: 'assets/images/sanitizer.jpg',
  ),
  Product(
    nameKey: 'pain_relief',
    price: '\$6.25',
    descriptionKey: 'pain_relief_desc',
    icon: Icons.medication_outlined,
    image: 'assets/images/tablets.jpg',
  ),
  Product(
    nameKey: 'daily_moisturizer',
    price: '\$11.00',
    descriptionKey: 'daily_moisturizer_desc',
    icon: Icons.spa_outlined,
    image: 'assets/images/cream.jpg',
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFF315C4C),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_pharmacy_rounded,
                color: Color(0xFFF2C078),
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'CarePoint',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        titleSpacing: 20,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'home'.tr().toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFF66766C),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.6,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'home_heading'.tr(),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.08,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    height: 140,
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF315C4C),
                      borderRadius: BorderRadius.circular(24),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/medkit.jpg'),
                        fit: BoxFit.cover,
                        opacity: 0.22,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'pharmacy_banner'.tr().toUpperCase(),
                          style: TextStyle(
                            color: Color(0xFFF2C078),
                            letterSpacing: 1.4,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'pharmacy_tagline'.tr(),
                          style: TextStyle(
                            color: Color(0xFFFAF8F3),
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                            height: 1.05,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 34,
                          height: 3,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2C078),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'products'.tr(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Text(
                        'items_count'.tr(args: ['${products.length}']),
                        style: const TextStyle(
                          color: Color(0xFF738077),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                return ProductCard(
                  product: products[index],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProductDetailPage(product: products[index]),
                    ),
                  ),
                );
              }, childCount: products.length),
            ),
          ),
        ],
      ),
    );
  }
}
