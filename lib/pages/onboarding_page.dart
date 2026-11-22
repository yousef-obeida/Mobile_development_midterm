import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:easy_localization/easy_localization.dart';

import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      PageViewModel(
        title: 'onboard1_title'.tr(),
        body: 'onboard1_body'.tr(),
        image: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Image.asset(
              'assets/images/medkit.jpg',
              width: 250,
              height: 260,
              fit: BoxFit.cover,
            ),
          ),
        ),
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            color: Color(0xFF263B31),
          ),
          bodyTextStyle: TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Color(0xFF738077),
          ),
        ),
      ),
      PageViewModel(
        title: 'onboard2_title'.tr(),
        body: 'onboard2_body'.tr(),
        image: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Image.asset(
              'assets/images/cream.jpg',
              width: 250,
              height: 260,
              fit: BoxFit.cover,
            ),
          ),
        ),
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            color: Color(0xFF263B31),
          ),
          bodyTextStyle: TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Color(0xFF738077),
          ),
        ),
      ),
      PageViewModel(
        title: 'onboard3_title'.tr(),
        body: 'onboard3_body'.tr(),
        image: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Image.asset(
              'assets/images/tablets.jpg',
              width: 250,
              height: 260,
              fit: BoxFit.cover,
            ),
          ),
        ),
        decoration: const PageDecoration(
          titleTextStyle: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            color: Color(0xFF263B31),
          ),
          bodyTextStyle: TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Color(0xFF738077),
          ),
        ),
      ),
    ];

    return IntroductionScreen(
      pages: pages,
      onDone: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      ),
      onSkip: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      ),
      showSkipButton: true,
      skip: Text('skip'.tr()),
      next: Text('next'.tr()),
      done: Text(
        'done'.tr(),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      dotsDecorator: const DotsDecorator(activeColor: Color(0xFF315C4C)),
    );
  }
}
