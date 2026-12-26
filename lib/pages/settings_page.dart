import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/settings_tile.dart';
import 'login_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _logOut(BuildContext context) async {
    await context.read<UserProvider>().logOut();
    if (!context.mounted) return;

    // Remove all the pages, so Back doesn't return to Home.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('settings')), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (user != null)
            SettingsTile(
              icon: Icons.person_outline,
              title: user.displayName ?? context.tr('name'),
              subtitle: user.email,
            ),
          SettingsTile(
            icon: Icons.language_outlined,
            title: context.tr('language'),
            trailing: FilledButton(
              onPressed: () => settings.changeLanguage(context),
              child: Text(settings.isArabic ? 'EN' : 'ع'),
            ),
          ),
          SettingsTile(
            icon: Icons.dark_mode_outlined,
            title: context.tr('dark_mode'),
            trailing: Switch(
              value: settings.isDark,
              onChanged: settings.changeTheme,
            ),
          ),
          SettingsTile(
            icon: Icons.logout,
            title: context.tr('log_out'),
            onTap: () => _logOut(context),
          ),
        ],
      ),
    );
  }
}
