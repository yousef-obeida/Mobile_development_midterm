import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

// All the API requests are in this file (Open Food Facts bilingual API, open CORS).
class ProductService {
  static const String _searchHost = 'search.openfoodfacts.org';
  static const String _productHost = 'world.openfoodfacts.org';
  static const String _fields =
      'code,product_name,product_name_en,product_name_ar,brands,image_front_url,image_url,ingredients_text,ingredients_text_en,ingredients_text_ar,quantity,generic_name,generic_name_en,generic_name_ar,categories';

  // Home page: get vitamins & supplements with real photos and Arabic/English names.
  Future<List<Product>> getProducts() async {
    final uri = Uri.https(_searchHost, '/search', {
      'q': 'فيتامين',
      'page_size': '40',
      'langs': 'ar',
      'fields': _fields,
    });
    final data = await _get(uri);
    final List hits = data['hits'] ?? const [];

    return hits
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .where((p) => p.id.isNotEmpty && p.hasNetworkImage && p.hasArabic)
        .toList();
  }

  // Details page: get one product by its barcode (code).
  Future<Product> getProductById(String id) async {
    final uri = Uri.https(_productHost, '/api/v2/product/$id.json', {
      'fields': _fields,
    });
    final data = await _get(uri);
    final product = data['product'];
    if (product is! Map<String, dynamic>) {
      throw Exception('Product not found: $id');
    }
    return Product.fromJson(product);
  }

  // Sends a GET request and returns the JSON as a map.
  Future<Map<String, dynamic>> _get(Uri uri) async {
    final response = await http.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }
    return jsonDecode(utf8.decode(response.bodyBytes));
  }
}
