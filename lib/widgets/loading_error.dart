import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// Shown when a GET request fails (Home and Details).
class LoadingError extends StatelessWidget {
  final VoidCallback onRetry;

  const LoadingError({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 48),
            const SizedBox(height: 12),
            Text(context.tr('error_loading'), textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: onRetry,
              child: Text(context.tr('try_again')),
            ),
          ],
        ),
      ),
    );
  }
}
