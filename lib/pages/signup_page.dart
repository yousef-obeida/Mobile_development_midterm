import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import 'home_page.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF315C4C),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.local_pharmacy_rounded,
                      size: 22,
                      color: Color(0xFFF2C078),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'CarePoint',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                      letterSpacing: -0.4,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SizedBox(
                  height: 135,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/cream.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'create_account'.tr(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'join_us'.tr(),
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 40),
              CustomTextField(label: 'name'.tr(), icon: Icons.person_outline),
              const SizedBox(height: 16),
              CustomTextField(label: 'email'.tr(), icon: Icons.email_outlined),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'password'.tr(),
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'confirm_password'.tr(),
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 32),
              CustomButton(
                label: 'sign_up'.tr(),
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('have_account'.tr()),
                  const SizedBox(width: 4),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      'login'.tr(),
                      style: const TextStyle(
                        color: Color(0xFF315C4C),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
