import 'package:flutter/material.dart';

import 'app_theme.dart';

// The small logo and the app name (Home, Login and Sign up).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: appGreen,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.local_pharmacy_rounded,
            color: appGold,
            size: 21,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'CarePoint',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}
