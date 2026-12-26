import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_service.dart';

// Holds the products list (Home page) and the opened product (Details page).
class ProductsProvider extends ChangeNotifier {
  final ProductService _service = ProductService();

  // Home page
  List<Product> products = [];
  bool isLoading = false;
  bool hasError = false;

  // Details page
  Product? selectedProduct;
  bool detailsHasError = false;
  String? _selectedId;

  Future<void> loadProducts() async {
    isLoading = true;
    hasError = false;
    notifyListeners(); // the page shows the spinner

    try {
      products = await _service.getProducts();
    } catch (e) {
      hasError = true;
    }

    isLoading = false;
    notifyListeners(); // the page shows the products or the error
  }

  Future<void> loadProductById(String id) async {
    _selectedId = id;
    selectedProduct = null; // null means "still loading"
    detailsHasError = false;
    notifyListeners();

    Product? product;
    try {
      product = await _service.getProductById(id);
    } catch (e) {
      product = null;
    }

    // The user already opened another product, so ignore this old answer.
    if (id != _selectedId) return;

    selectedProduct = product;
    detailsHasError = product == null;
    notifyListeners();
  }
}
