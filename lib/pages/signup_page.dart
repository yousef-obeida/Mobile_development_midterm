import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import '../widgets/app_logo.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/error_snack_bar.dart';
import '../widgets/google_button.dart';
import 'home_page.dart';

// StatefulWidget only because the controllers must be disposed.
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final error = await context.read<UserProvider>().signUp(
      name: _name.text.trim(),
      email: _email.text.trim(),
      password: _password.text,
      confirmPassword: _confirmPassword.text,
    );
    if (!mounted) return;

    if (error != null) {
      showErrorSnackBar(context, error);
      return;
    }
    // Remove Login and Sign up, so Back doesn't return to them.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
      (route) => false,
    );
  }

  Future<void> _signUpWithGoogle() async {
    final error = await context.read<UserProvider>().loginWithGoogle();
    if (!mounted) return;

    if (error != null) {
      showErrorSnackBar(context, error);
      return;
    }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<UserProvider>().isLoading;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppLogo(),
              const SizedBox(height: 24),
              Text(
                context.tr('create_account'),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr('join_us'),
                style: TextStyle(fontSize: 16, color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 24),
              CustomTextField(
                controller: _name,
                label: context.tr('name'),
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _email,
                label: context.tr('email'),
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _password,
                label: context.tr('password'),
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _confirmPassword,
                label: context.tr('confirm_password'),
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 24),
              CustomButton(
                label: context.tr('sign_up'),
                isLoading: isLoading,
                onTap: _signUp,
              ),
              const SizedBox(height: 12),
              Center(child: Text(context.tr('or'))),
              const SizedBox(height: 12),
              GoogleButton(onTap: isLoading ? null : _signUpWithGoogle),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(context.tr('have_account')),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(context.tr('login')),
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
