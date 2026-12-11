import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'package:hello_ensia/core/services/auth_service.dart';
import 'package:hello_ensia/core/widgets/custom_text_field.dart';
import 'package:hello_ensia/core/widgets/password_text_field.dart';
import 'package:hello_ensia/core/widgets/primary_button.dart';
import 'auth_validator.dart';
import 'signup_screen.dart';
import 'enterprise_login_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    setState(() => _isLoading = false);

    final isAdmin =
        _emailController.text.trim().toLowerCase() ==
        AuthService.adminEmail.toLowerCase();
    AuthService.instance.setRole(isAdmin ? UserRole.admin : UserRole.user);
    Navigator.pushNamedAndRemoveUntil(
      context,
      isAdmin ? '/admin-home' : '/normal-home',
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.primary, width: 2),
                  ),
                  child: Icon(
                    Icons.location_on_outlined,
                    color: colors.secondary,
                    size: 42,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.lostAndFound,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Text(
                            l10n.login,
                            style: TextStyle(
                              color: colors.onPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignupScreen(),
                            ),
                          ),
                          child: SizedBox(
                            height: 44,
                            child: Center(child: Text(l10n.signUp)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                CustomTextField(
                  controller: _emailController,
                  label: l10n.email,
                  hint: l10n.emailHint,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => AuthValidator.email(value, l10n),
                ),
                const SizedBox(height: 16),
                PasswordTextField(
                  controller: _passwordController,
                  validator: (value) => AuthValidator.password(value, l10n),
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const ForgotPasswordScreen(isEnterprise: false),
                      ),
                    ),
                    child: Text(
                      l10n.forgotPassword,
                      style: TextStyle(color: colors.primary),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                PrimaryButton(
                  text: l10n.login,
                  isLoading: _isLoading,
                  onPressed: _login,
                ),
                const SizedBox(height: 18),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EnterpriseLoginScreen(),
                    ),
                  ),
                  child: Text(
                    l10n.continueAsEnterprise,
                    style: TextStyle(color: colors.primary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
