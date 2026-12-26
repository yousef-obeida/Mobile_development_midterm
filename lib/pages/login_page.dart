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
import 'signup_page.dart';

// StatefulWidget only because the controllers must be disposed.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final error = await context.read<UserProvider>().login(
      _email.text.trim(),
      _password.text,
    );
    _showResult(error);
  }

  Future<void> _loginWithGoogle() async {
    final error = await context.read<UserProvider>().loginWithGoogle();
    _showResult(error);
  }

  // No error: open Home. Error: show the message.
  void _showResult(String? error) {
    if (!mounted) return;

    if (error != null) {
      showErrorSnackBar(context, error);
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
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
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/images/medkit.jpg',
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                context.tr('welcome_back'),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr('login_to_continue'),
                style: TextStyle(fontSize: 16, color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 24),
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
              const SizedBox(height: 24),
              CustomButton(
                label: context.tr('login'),
                isLoading: isLoading,
                onTap: _login,
              ),
              const SizedBox(height: 12),
              Center(child: Text(context.tr('or'))),
              const SizedBox(height: 12),
              GoogleButton(onTap: isLoading ? null : _loginWithGoogle),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(context.tr('no_account')),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SignupPage()),
                    ),
                    child: Text(context.tr('sign_up')),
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
