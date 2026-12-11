import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'package:hello_ensia/core/widgets/custom_back_button.dart';
import 'package:hello_ensia/core/widgets/password_text_field.dart';
import 'package:hello_ensia/core/widgets/primary_button.dart';
import 'auth_validator.dart';

class NewPasswordScreen extends StatefulWidget {
  final bool isEnterprise;

  const NewPasswordScreen({super.key, this.isEnterprise = false});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _resetPassword() {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.passwordResetSuccess)));
    Navigator.pushNamedAndRemoveUntil(
      context,
      widget.isEnterprise ? '/enterprise-login' : '/login',
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CustomBackButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 10, 24, 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.createNewPassword,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.chooseNewPassword,
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                PasswordTextField(
                  controller: _passwordController,
                  label: l10n.newPassword,
                  validator: (value) => AuthValidator.password(value, l10n),
                ),
                const SizedBox(height: 16),
                PasswordTextField(
                  controller: _confirmPasswordController,
                  label: l10n.confirmPassword,
                  validator: (value) {
                    final requiredError = AuthValidator.requiredValue(
                      value,
                      l10n.confirmPassword,
                      l10n,
                    );
                    if (requiredError != null) return requiredError;
                    if (value != _passwordController.text) {
                      return l10n.passwordsDoNotMatch;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                PrimaryButton(
                  text: l10n.resetPassword,
                  onPressed: _resetPassword,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
