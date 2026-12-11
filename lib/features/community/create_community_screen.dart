import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:hello_ensia/core/services/auth_service.dart';

import 'package:hello_ensia/core/widgets/custom_back_button.dart';
import 'package:hello_ensia/core/widgets/custom_text_field.dart';
import 'package:hello_ensia/core/widgets/primary_button.dart';
import 'community.dart';
import 'community_validator.dart';

class CreateCommunityScreen extends StatefulWidget {
  const CreateCommunityScreen({super.key});

  @override
  State<CreateCommunityScreen> createState() => _CreateCommunityScreenState();
}

class _CreateCommunityScreenState extends State<CreateCommunityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Community(
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      location: _locationController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
    );

    final waitingDialog = showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Row(
            children: [
              Icon(
                Icons.hourglass_top,
                color: Theme.of(context).colorScheme.primary,
              ),
              SizedBox(width: 10),
              Expanded(child: Text(l10n.requestSubmitted)),
            ],
          ),
          content: Text(
            l10n.communityRequestSubmittedMessage,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );

    await Future<void>.delayed(const Duration(seconds: 10));
    if (!mounted) return;

    Navigator.of(context, rootNavigator: true).pop();
    await waitingDialog;
    if (!mounted) return;
    AuthService.instance.setRole(UserRole.communityAdmin);
    Navigator.pushReplacementNamed(context, '/community-dashboard');
  }

  void _handleBack() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/enterprise-login',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: CustomBackButton(onPressed: _handleBack),
        title: Text(l10n.createYourCommunity),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
            children: [
              CustomTextField(
                controller: _nameController,
                label: l10n.communityName,
                hint: l10n.centralMetroStation,
                validator: (value) => CommunityValidator.requiredValue(
                  value,
                  l10n.communityName,
                  l10n,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descriptionController,
                label: l10n.communityDescription,
                hint: l10n.briefCommunityDescription,
                maxLines: 4,
                validator: (value) => CommunityValidator.requiredValue(
                  value,
                  l10n.communityDescription,
                  l10n,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _locationController,
                label: l10n.location,
                hint: l10n.addressOrArea,
                validator: (value) => CommunityValidator.requiredValue(
                  value,
                  l10n.location,
                  l10n,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _phoneController,
                label: l10n.phoneNumber,
                keyboardType: TextInputType.phone,
                validator: (value) => CommunityValidator.phone(value, l10n),
              ),
              const SizedBox(height: 24),
              PrimaryButton(text: l10n.createYourCommunity, onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
