import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// Shows a translated error message at the bottom of the screen.
void showErrorSnackBar(BuildContext context, String errorKey) {
  final colors = Theme.of(context).colorScheme;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: colors.error,
        content: Text(
          context.tr(errorKey),
          style: TextStyle(color: colors.onError),
        ),
      ),
    );
}
