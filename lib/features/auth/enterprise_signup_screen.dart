import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/core/widgets/custom_back_button.dart';
import 'package:hello_ensia/core/widgets/custom_text_field.dart';
import 'package:hello_ensia/core/widgets/password_text_field.dart';
import 'package:hello_ensia/core/widgets/primary_button.dart';
import 'auth_validator.dart';

class EnterpriseSignupScreen extends StatefulWidget {
  const EnterpriseSignupScreen({super.key});

  @override
  State<EnterpriseSignupScreen> createState() => _EnterpriseSignupScreenState();
}

class _EnterpriseSignupScreenState extends State<EnterpriseSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _organisationController = TextEditingController();
  final _contactController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _consent = false;

  @override
  void dispose() {
    _organisationController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _register() {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_consent) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.pleaseAcceptConsent)));
      return;
    }
    Navigator.pushNamed(context, '/create-community');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.authBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CustomBackButton(),
        title: Text(l10n.enterpriseRegistration),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 10, 24, 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextField(
                  controller: _organisationController,
                  label: l10n.enterpriseName,
                  validator: (value) => AuthValidator.requiredValue(
                    value,
                    l10n.organisationName,
                    l10n,
                  ),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _contactController,
                  label: l10n.contactPersonName,
                  validator: (value) => AuthValidator.requiredValue(
                    value,
                    l10n.contactName,
                    l10n,
                  ),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _emailController,
                  label: l10n.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => AuthValidator.email(value, l10n),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _phoneController,
                  label: l10n.phoneNumber,
                  keyboardType: TextInputType.phone,
                  validator: (value) => AuthValidator.phone(value, l10n),
                ),
                const SizedBox(height: 16),
                PasswordTextField(
                  controller: _passwordController,
                  validator: (value) => AuthValidator.password(value, l10n),
                ),
                const SizedBox(height: 16),
                PasswordTextField(
                  controller: _confirmController,
                  label: l10n.confirmPassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.pleaseConfirmPassword;
                    }
                    if (value != _passwordController.text) {
                      return l10n.passwordsDoNotMatch;
                    }
                    return null;
                  },
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  activeColor: AppColors.authPrimary,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _consent,
                  onChanged: (value) =>
                      setState(() => _consent = value ?? false),
                  title: Text(
                    l10n.acceptEnterpriseConsent,
                    style: TextStyle(color: AppColors.authSecondaryText),
                  ),
                ),
                const SizedBox(height: 12),
                PrimaryButton(text: l10n.register, onPressed: _register),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
