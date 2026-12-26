import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_midterm/models/product.dart';
import 'package:mobile_midterm/providers/cart_provider.dart';
import 'package:mobile_midterm/widgets/google_button.dart';

const _sampleProduct = Product(
  id: '0074312516979',
  title: 'Biotin',
  brand: "Nature's Bounty",
  quantity: '120 softgels',
  categories: 'Vitamins',
  description: 'Vitamin supplement',
  image: 'assets/images/capsules.jpg',
  fallbackImage: 'assets/images/capsules.jpg',
);

void main() {
  test('CartProvider adds, updates, removes, and clears items', () {
    final cart = CartProvider();
    expect(cart.isEmpty, true);
    expect(cart.totalItems, 0);

    cart.addToCart(_sampleProduct);
    expect(cart.totalItems, 1);
    expect(cart.quantityOf(_sampleProduct.id), 1);

    cart.addToCart(_sampleProduct);
    expect(cart.totalItems, 2);
    expect(cart.quantityOf(_sampleProduct.id), 2);

    cart.decreaseQuantity(_sampleProduct.id);
    expect(cart.totalItems, 1);

    cart.decreaseQuantity(_sampleProduct.id);
    expect(cart.isEmpty, true);

    cart.addToCart(_sampleProduct);
    cart.removeFromCart(_sampleProduct.id);
    expect(cart.isEmpty, true);

    cart.addToCart(_sampleProduct);
    cart.clearCart();
    expect(cart.isEmpty, true);
  });

  testWidgets('GoogleLogo renders the vector CustomPaint mark', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: Center(child: GoogleLogo(size: 24))),
      ),
    );

    expect(find.byType(GoogleLogo), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(GoogleLogo),
        matching: find.byType(CustomPaint),
      ),
      findsOneWidget,
    );
  });
}
