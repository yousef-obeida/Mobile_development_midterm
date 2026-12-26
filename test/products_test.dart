import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mobile_midterm/pages/home_page.dart';
import 'package:mobile_midterm/providers/cart_provider.dart';
import 'package:mobile_midterm/providers/products_provider.dart';
import 'package:provider/provider.dart';

Map<String, dynamic> offHitJson(
  String code, {
  required String nameEn,
  required String nameAr,
  required dynamic brands,
  String? imageUrl,
  String quantity = '40 capsules',
  dynamic categories = const ['en:dietary-supplements', 'en:vitamins'],
}) => {
  'code': code,
  'product_name': nameEn,
  'product_name_en': nameEn,
  'product_name_ar': nameAr,
  'brands': brands,
  'quantity': quantity,
  'categories': categories,
  'generic_name_en': 'Vitamin supplement',
  'generic_name_ar': 'مكمل غذائي بالفيتامينات',
  'ingredients_text_en': 'Vitamin C, Ascorbic Acid.',
  'ingredients_text_ar': 'فيتامين C، حمض الأسكوربيك.',
  'image_front_url': ?imageUrl,
};

final _prod1 = offHitJson(
  '4066447831504',
  nameEn: 'Vitamin C depot capsules 40 pcs',
  nameAr: 'فيتامين C ممتد المفعول كبسولات 40 حبة',
  brands: ['xx:Mivolis'],
  imageUrl: 'https://images.openfoodfacts.org/images/products/1/front_de.400.jpg',
  quantity: '40 capsules',
);
final _prod2 = offHitJson(
  '4066447831559',
  nameEn: 'Vitamin D3 5600 IU soft capsules',
  nameAr: 'فيتامين D3 5600 وحدة دولية كبسولات طرية',
  brands: ['xx:Mivolis'],
  imageUrl: 'https://images.openfoodfacts.org/images/products/2/front_de.400.jpg',
  quantity: '12 capsules',
);
final _prodNoImage = offHitJson(
  '0000000000000',
  nameEn: 'No Image Item',
  nameAr: 'منتج بدون صورة',
  brands: const [],
);
final _prodNoArabic = offHitJson(
  '0000000000001',
  nameEn: 'English Only Item',
  nameAr: '',
  brands: const ['xx:Brand'],
  imageUrl: 'https://images.openfoodfacts.org/images/products/3/front_en.400.jpg',
);

// A fake Open Food Facts server, so the tests don't need the internet.
http.Client fakeServer({int status = 200}) => MockClient((request) async {
  const headers = {'content-type': 'application/json; charset=utf-8'};
  final path = request.url.path;
  if (path == '/search') {
    return http.Response(
      jsonEncode({
        'hits': [_prod1, _prodNoImage, _prodNoArabic, _prod2],
      }),
      status,
      headers: headers,
    );
  }
  if (path.contains('4066447831504')) {
    // Product 1 answers slowly, to test opening another product meanwhile.
    await Future.delayed(const Duration(milliseconds: 50));
    return http.Response(
      jsonEncode({
        'code': '4066447831504',
        'product': {
          ..._prod1,
          'brands': 'Mivolis',
          'categories': 'Dietary supplements, Vitamins',
        },
      }),
      status,
      headers: headers,
    );
  }
  return http.Response(
    jsonEncode({
      'code': '4066447831559',
      'product': {
        ..._prod2,
        'brands': 'Mivolis',
        'categories': 'Vitamins',
      },
    }),
    status,
    headers: headers,
  );
});

void main() {
  test('loadProducts keeps bilingual Open Food Facts items with images', () async {
    final provider = ProductsProvider();
    await http.runWithClient(provider.loadProducts, fakeServer);

    expect(provider.isLoading, false);
    expect(provider.products.map((p) => p.title), [
      'Vitamin C depot capsules 40 pcs',
      'Vitamin D3 5600 IU soft capsules',
    ]);
    expect(provider.products.first.titleAr, 'فيتامين C ممتد المفعول كبسولات 40 حبة');
    expect(
      provider.products.first.descriptionAr,
      contains('مكمل غذائي بالفيتامينات'),
    );
    expect(provider.products.first.subtitle, 'Mivolis');
    expect(provider.products.first.categories, 'dietary supplements, vitamins');
    expect(
      provider.products.first.image,
      'https://images.openfoodfacts.org/images/products/1/front_de.400.jpg',
    );
    expect(provider.products.first.fallbackImage, 'assets/images/capsules.jpg');
  });

  test('a failed request sets the errors', () async {
    final provider = ProductsProvider();
    await http.runWithClient(() async {
      await provider.loadProducts();
      await provider.loadProductById('4066447831559');
    }, () => fakeServer(status: 500));

    expect(provider.hasError, true);
    expect(provider.detailsHasError, true);
  });

  test('a late answer does not replace the newer product', () async {
    final provider = ProductsProvider();
    await http.runWithClient(() async {
      final slow = provider.loadProductById('4066447831504');
      await provider.loadProductById('4066447831559');
      await slow;
    }, fakeServer);

    expect(provider.selectedProduct?.id, '4066447831559');
    expect(provider.selectedProduct?.brand, 'Mivolis');
  });

  testWidgets('Home shows a spinner while the products load', (tester) async {
    final provider = ProductsProvider()..isLoading = true;
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: provider),
          ChangeNotifierProvider(create: (_) => CartProvider()),
        ],
        child: const MaterialApp(home: HomePage()),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
