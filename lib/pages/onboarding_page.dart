import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  void _openLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  // The 3 pages have the same design, only the text and picture change.
  PageViewModel _buildPage(
    BuildContext context, {
    required String title,
    required String body,
    required String image,
  }) {
    final colors = Theme.of(context).colorScheme;

    return PageViewModel(
      title: title,
      body: body,
      image: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: Image.asset(image, width: 250, height: 260, fit: BoxFit.cover),
        ),
      ),
      decoration: PageDecoration(
        titleTextStyle: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w800,
          color: colors.onSurface,
        ),
        bodyTextStyle: TextStyle(
          fontSize: 15,
          height: 1.5,
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        _buildPage(
          context,
          title: context.tr('onboard1_title'),
          body: context.tr('onboard1_body'),
          image: 'assets/images/medkit.jpg',
        ),
        _buildPage(
          context,
          title: context.tr('onboard2_title'),
          body: context.tr('onboard2_body'),
          image: 'assets/images/cream.jpg',
        ),
        _buildPage(
          context,
          title: context.tr('onboard3_title'),
          body: context.tr('onboard3_body'),
          image: 'assets/images/tablets.jpg',
        ),
      ],
      onDone: () => _openLogin(context),
      onSkip: () => _openLogin(context),
      showSkipButton: true,
      skip: Text(context.tr('skip')),
      next: Text(context.tr('next')),
      done: Text(
        context.tr('done'),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      dotsDecorator: DotsDecorator(
        activeColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
