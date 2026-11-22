import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../main.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    final appState = MyApp.of(context);
    final isDark = appState?.isDark ?? false;
    final isArabic = context.locale.languageCode == 'ar';
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr()), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                'settings'.tr().toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(18),
              ),
              child: ListTile(
                leading: Icon(Icons.dark_mode_outlined, color: colors.primary),
                title: Text(
                  'dark_mode'.tr(),
                  style: TextStyle(color: colors.onSurface),
                ),
                trailing: Switch(
                  value: isDark,
                  activeThumbColor: colors.primary,
                  onChanged: (value) {
                    appState?.toggleTheme(value);
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(18),
              ),
              child: ListTile(
                leading: Icon(Icons.language_outlined, color: colors.primary),
                title: Text(
                  'language'.tr(),
                  style: TextStyle(color: colors.onSurface),
                ),
                trailing: GestureDetector(
                  onTap: () {
                    final newLocale = isArabic
                        ? const Locale('en')
                        : const Locale('ar');
                    context.setLocale(newLocale);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isArabic ? 'EN' : String.fromCharCode(0x0639),
                      style: TextStyle(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
