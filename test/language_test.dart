import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_midterm/main.dart';
import 'package:mobile_midterm/providers/settings_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('changing the language updates the provider', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();

    await tester.runAsync(() async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'assets/lang',
          fallbackLocale: const Locale('en'),
          child: AppProviders(
            child: MaterialApp(
              home: Builder(
                builder: (context) {
                  final settings = context.watch<SettingsProvider>();
                  return TextButton(
                    onPressed: () => settings.changeLanguage(context),
                    child: Text(settings.locale.languageCode),
                  );
                },
              ),
            ),
          ),
        ),
      );
      await Future.delayed(const Duration(milliseconds: 200));
      await tester.pump();
      expect(find.text('en'), findsOneWidget);

      tester.widget<TextButton>(find.byType(TextButton)).onPressed!();
      await Future.delayed(const Duration(milliseconds: 200));
      await tester.pump();
      expect(find.text('ar'), findsOneWidget);
    });
  });
}
