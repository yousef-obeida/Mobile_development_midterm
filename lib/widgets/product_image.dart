import 'package:flutter/material.dart';

// A product picture from assets or the internet, with fallback on load errors.
class ProductImage extends StatelessWidget {
  final String url;
  final String? fallbackAsset;

  const ProductImage({super.key, required this.url, this.fallbackAsset});

  @override
  Widget build(BuildContext context) {
    final isNetwork = url.startsWith('http://') || url.startsWith('https://');

    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: isNetwork ? const EdgeInsets.all(12) : EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(22),
      ),
      child: isNetwork
          ? Image.network(
              url,
              headers: const {'Accept': 'image/*'},
              fit: BoxFit.contain,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : const Center(child: CircularProgressIndicator()),
              errorBuilder: (context, error, stackTrace) {
                debugPrint('Image load failed for $url: $error');
                if (fallbackAsset != null && fallbackAsset!.isNotEmpty) {
                  return Image.asset(
                    fallbackAsset!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.medication_outlined, size: 48),
                  );
                }
                return const Icon(Icons.image_not_supported_outlined, size: 48);
              },
            )
          : Image.asset(
              url,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.medication_outlined, size: 48),
            ),
    );
  }
}
