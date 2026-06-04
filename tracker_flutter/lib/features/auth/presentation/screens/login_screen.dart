import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/providers/providers.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/custom_widgets.dart';
import '../../../../config/router/app_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _fillDemoCredentials(String email, String password) {
    _emailController.text = email;
    _passwordController.text = password;
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      ref.read(authLoadingProvider.notifier).state = true;

      try {
        final authRepository = ref.read(authRepositoryProvider);
        await authRepository.signIn(
          _emailController.text.trim(),
          _passwordController.text,
        );

        if (mounted) {
          SuccessSnackbar.show(context, 'Login successful');
          context.goNamed(AppRoute.dashboard.name);
        }
      } catch (e) {
        if (mounted) {
          showDialog(
            context: context,
            builder: (context) => ErrorDialog(
              title: 'Login Error',
              message: _formatErrorMessage(e),
            ),
          );
        }
      } finally {
        if (mounted) {
          ref.read(authLoadingProvider.notifier).state = false;
        }
      }
    }
  }

  String _formatErrorMessage(Object error) {
    final message = error.toString();
    if (message.startsWith('Exception: ')) {
      return message.replaceFirst('Exception: ', '');
    }
    return message;
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authLoadingProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo/Title
                const Text(
                  'Fuel Tracker',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const SizedBox(height: 48),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: AppConstants.demoAccounts.map((account) {
                    return ElevatedButton(
                      onPressed: () {
                        _fillDemoCredentials(
                          account['email']!,
                          account['password']!,
                        );
                      },
                      child: Text(account['role']!),
                    );
                  }).toList(),
                ),

                // Email field
                AppTextFormField(
                  labelText: 'Email',
                  hintText: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.validateEmail,
                ),
                const SizedBox(height: 16),

                // Password field
                AppTextFormField(
                  labelText: 'Password',
                  hintText: 'Enter your password',
                  controller: _passwordController,
                  obscureText: true,
                  validator: Validators.validatePassword,
                ),
                const SizedBox(height: 24),

                // Login button
                PrimaryButton(
                  label: 'Login',
                  isLoading: isLoading,
                  onPressed: _handleLogin,
                ),
                const SizedBox(height: 16),

                // Sign up link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        context.goNamed(AppRoute.register.name);
                      },
                      child: const Text(
                        'Sign up',
                        style: TextStyle(
                          color: Colors.blue,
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
      ),
    );
  }
}
