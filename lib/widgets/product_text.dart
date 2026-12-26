import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../models/product.dart';

// Uses the API's Arabic fields when the app is in Arabic, or optional overrides in ar.json.
String productTitle(BuildContext context, Product product) {
  final isArabic = context.locale.languageCode == 'ar';
  final fallback = (isArabic && product.titleAr.isNotEmpty)
      ? product.titleAr
      : product.title;
  return _translate(context, 'product_title.${product.id}', fallback);
}

String productDescription(BuildContext context, Product product) {
  final isArabic = context.locale.languageCode == 'ar';
  final fallback = (isArabic && product.descriptionAr.isNotEmpty)
      ? product.descriptionAr
      : product.description;
  return _translate(context, 'product_description.${product.id}', fallback);
}

// If there is no override for this key, show the text from the API.
String _translate(BuildContext context, String key, String apiText) {
  return trExists(key, context: context) ? context.tr(key) : apiText;
}
