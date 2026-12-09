import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:image_picker/image_picker.dart';

import 'dart:typed_data';

import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/core/widgets/custom_back_button.dart';
import 'package:hello_ensia/core/widgets/custom_text_field.dart';
import 'package:hello_ensia/core/widgets/primary_button.dart';
import 'lost_item.dart';
import 'lost_item_validator.dart';
import 'category_selector.dart';
import 'photo_upload_area.dart';

class PostLostItemScreen extends StatefulWidget {
  const PostLostItemScreen({super.key});

  @override
  State<PostLostItemScreen> createState() => _PostLostItemScreenState();
}

class _PostLostItemScreenState extends State<PostLostItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _communityNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _contactNameController = TextEditingController();
  final _contactController = TextEditingController();
  final _dateController = TextEditingController();
  String? _selectedCategory;
  DateTime? _dateLost;
  Uint8List? _selectedImageBytes;

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _communityNameController.dispose();
    _descriptionController.dispose();
    _contactNameController.dispose();
    _contactController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: _dateLost ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.authPrimary,
            surface: AppColors.authCard,
            onPrimary: Colors.white,
            onSurface: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (selected != null) {
      setState(() {
        _dateLost = selected;
        _dateController.text = MaterialLocalizations.of(
          context,
        ).formatMediumDate(selected);
      });
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image == null) return;

    final bytes = await image.readAsBytes();
    if (!mounted) return;
    setState(() => _selectedImageBytes = bytes);
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.pleaseSelectCategory)));
      return;
    }
    if (_dateLost == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.pleaseSelectDateLost)));
      return;
    }

    LostItem(
      category: _selectedCategory!,
      name: _nameController.text.trim(),
      location: _locationController.text.trim(),
      communityName: _communityNameController.text.trim(),
      dateLost: _dateLost!,
      description: _descriptionController.text.trim(),
      contactName: _contactNameController.text.trim(),
      contactInformation: _contactController.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.lostItemSubmitted),
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.pushReplacementNamed(context, '/community-browse');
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
        title: Text(l10n.postLostItem),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
            children: [
              PhotoUploadArea(
                imageBytes: _selectedImageBytes,
                onTap: _pickImage,
              ),
              const SizedBox(height: 24),
              const Text(
                'Category',
                style: TextStyle(
                  color: AppColors.authText,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              CategorySelector(
                selected: _selectedCategory,
                onSelected: (category) =>
                    setState(() => _selectedCategory = category),
              ),
              const SizedBox(height: 22),
              CustomTextField(
                controller: _nameController,
                label: l10n.itemName,
                hint: l10n.blackSamsungPhone,
                validator: (value) =>
                    LostItemValidator.requiredValue(value, l10n.itemName, l10n),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _locationController,
                label: l10n.whereDidYouLoseIt,
                hint: l10n.universityLibrary,
                validator: (value) =>
                    LostItemValidator.requiredValue(value, l10n.location, l10n),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _communityNameController,
                label: l10n.communityName,
                hint: l10n.exampleEnsiaCampus,
                validator: (value) => LostItemValidator.requiredValue(
                  value,
                  l10n.communityName,
                  l10n,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: l10n.dateLost,
                hint: l10n.selectDate,
                controller: _dateController,
                readOnly: true,
                onTap: _pickDate,
                suffixIcon: const Icon(
                  Icons.calendar_today,
                  color: AppColors.authAccent,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descriptionController,
                label: l10n.description,
                hint: l10n.blackPhoneBlueCase,
                maxLines: 4,
                validator: (value) => LostItemValidator.requiredValue(
                  value,
                  l10n.description,
                  l10n,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.ownerContactInformation,
                style: TextStyle(
                  color: AppColors.authText,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _contactNameController,
                label: l10n.name,
                validator: (value) => LostItemValidator.requiredValue(
                  value,
                  l10n.contactName,
                  l10n,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _contactController,
                label: l10n.phoneOrEmail,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => LostItemValidator.requiredValue(
                  value,
                  l10n.phoneOrEmail,
                  l10n,
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(text: l10n.postLostItemAction, onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
