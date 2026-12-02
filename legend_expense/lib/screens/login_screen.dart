import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  // The parent checks the credentials and answers true / false.
  final bool Function(String username, String password) onLogin;

  const LoginScreen({super.key, required this.onLogin});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  String _error = '';

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    final ok = widget.onLogin(_username.text.trim(), _password.text);
    if (!ok) {
      setState(() => _error = 'Wrong username or password. Try again.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Image.asset('assets/images/logo.png', width: 110, height: 110),
              const SizedBox(height: 14),
              const Text(
                'LegendExpense',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 4),
              const Text(
                'Track every penny you spend',
                style: TextStyle(color: AppColors.grey),
              ),
              const SizedBox(height: 28),
              AppTextField(label: 'Username', controller: _username),
              AppTextField(
                label: 'Password',
                controller: _password,
                obscure: true,
              ),
              if (_error.isNotEmpty)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDE8E8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _error,
                    style: const TextStyle(
                      color: AppColors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _login,
                  child: const Text('Login'),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Demo account: ahmad / 1234',
                style: TextStyle(fontSize: 13, color: AppColors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
