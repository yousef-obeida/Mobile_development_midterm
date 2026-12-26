class Product {
  final String id;
  final String title;
  final String titleAr;
  final String brand;
  final String quantity;
  final String categories;
  final String description;
  final String descriptionAr;
  final String image;
  final String fallbackImage;

  const Product({
    required this.id,
    required this.title,
    this.titleAr = '',
    required this.brand,
    required this.quantity,
    required this.categories,
    required this.description,
    this.descriptionAr = '',
    required this.image,
    required this.fallbackImage,
  });

  // Turns an Open Food Facts hit/product JSON map into a bilingual Product.
  factory Product.fromJson(Map<String, dynamic> json) {
    final nameEn = _cleanText(json['product_name_en']);
    final nameDefault = _cleanText(json['product_name']);
    final nameAr = _cleanText(json['product_name_ar']);

    final title = nameEn.isNotEmpty
        ? nameEn
        : (nameDefault.isNotEmpty
              ? nameDefault
              : (nameAr.isNotEmpty ? nameAr : 'Supplement'));

    final brand = _cleanTag(json['brands']);
    final quantity = _cleanText(json['quantity']);
    final categories = _cleanTagList(json['categories'], limit: 3);

    final genericEn = _cleanText(json['generic_name_en']);
    final genericDefault = _cleanText(json['generic_name']);
    final genericAr = _cleanText(json['generic_name_ar']);

    final ingredientsEn = _cleanText(json['ingredients_text_en']);
    final ingredientsDefault = _cleanText(json['ingredients_text']);
    final ingredientsAr = _cleanText(json['ingredients_text_ar']);

    final enParts = <String>[
      if (genericEn.isNotEmpty)
        genericEn
      else if (genericDefault.isNotEmpty)
        genericDefault,
      if (ingredientsEn.isNotEmpty)
        ingredientsEn
      else if (ingredientsDefault.isNotEmpty)
        ingredientsDefault,
    ];
    final description = enParts.isNotEmpty
        ? enParts.join('\n\n')
        : (categories.isNotEmpty ? categories : 'No description available.');

    final arParts = <String>[
      if (genericAr.isNotEmpty) genericAr,
      if (ingredientsAr.isNotEmpty) ingredientsAr,
    ];
    final descriptionAr = arParts.join('\n\n');

    final frontUrl = _cleanText(json['image_front_url']);
    final fallbackUrl = _cleanText(json['image_url']);
    final fallbackImage = _pickImage('$title $nameAr $quantity $categories');
    final image = frontUrl.isNotEmpty
        ? frontUrl
        : (fallbackUrl.isNotEmpty ? fallbackUrl : fallbackImage);

    return Product(
      id: _cleanText(json['code']),
      title: title,
      titleAr: nameAr,
      brand: brand,
      quantity: quantity,
      categories: categories,
      description: description,
      descriptionAr: descriptionAr,
      image: image,
      fallbackImage: fallbackImage,
    );
  }

  // Shown under the title on cards and the details page (no price).
  String get subtitle {
    if (brand.isNotEmpty) return brand;
    if (quantity.isNotEmpty) return quantity;
    return 'Supplement';
  }

  bool get hasNetworkImage =>
      image.startsWith('http://') || image.startsWith('https://');

  bool get hasArabic => titleAr.isNotEmpty;

  static String _cleanText(dynamic value) {
    if (value == null) return '';
    return value.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  // Open Food Facts search returns tags like ["xx:Nature's Bounty"], while
  // product lookup returns plain strings like "Nature's Bounty".
  static String _stripLangPrefix(String tag) {
    final trimmed = tag.trim();
    if (RegExp(r'^[a-z]{2}:').hasMatch(trimmed)) {
      return trimmed.substring(3).replaceAll('-', ' ').trim();
    }
    return trimmed;
  }

  static String _cleanTag(dynamic value) {
    if (value is List && value.isNotEmpty) {
      return _stripLangPrefix(value.first.toString());
    }
    if (value is String) {
      return _stripLangPrefix(value.split(',').first);
    }
    return '';
  }

  static String _cleanTagList(dynamic value, {int limit = 3}) {
    final rawItems = value is List
        ? value.map((e) => e.toString())
        : (value is String ? value.split(',') : const <String>[]);

    final cleaned = rawItems
        .map(_stripLangPrefix)
        .where((s) => s.isNotEmpty)
        .take(limit)
        .toList();
    return cleaned.join(', ');
  }

  static String _pickImage(String text) {
    final lower = text.toLowerCase();
    if (lower.contains('capsule') ||
        lower.contains('softgel') ||
        lower.contains('gumm')) {
      return 'assets/images/capsules.jpg';
    }
    if (lower.contains('cream') ||
        lower.contains('lotion') ||
        lower.contains('balm') ||
        lower.contains('gel')) {
      return 'assets/images/cream.jpg';
    }
    if (lower.contains('liquid') ||
        lower.contains('syrup') ||
        lower.contains('spray') ||
        lower.contains('drop')) {
      return 'assets/images/sanitizer.jpg';
    }
    if (lower.contains('tablet') || lower.contains('pill')) {
      return 'assets/images/tablets.jpg';
    }
    return 'assets/images/medkit.jpg';
  }
}
