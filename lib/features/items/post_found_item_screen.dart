import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hello_ensia/core/theme/app_colors.dart';
import 'package:hello_ensia/core/widgets/custom_back_button.dart';
import 'package:hello_ensia/core/widgets/custom_text_field.dart';
import 'package:hello_ensia/core/widgets/primary_button.dart';

class PostFoundItemScreen extends StatefulWidget {
  const PostFoundItemScreen({super.key});

  @override
  State<PostFoundItemScreen> createState() => _PostFoundItemScreenState();
}

class _PostFoundItemScreenState extends State<PostFoundItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _communityNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _finderNameController = TextEditingController();
  final _contactController = TextEditingController();
  final _dateController = TextEditingController();

  static const _categories = <String>[
    'Phones',
    'Keys',
    'Tech',
    'Wallets',
    'Bags',
    'Documents',
    'Clothing',
    'Other',
  ];

  String? _selectedCategory;
  DateTime? _dateFound;
  Uint8List? _selectedImageBytes;

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _communityNameController.dispose();
    _descriptionController.dispose();
    _finderNameController.dispose();
    _contactController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  String? _requiredValue(
    String? value,
    String fieldName,
    AppLocalizations l10n,
  ) {
    if (value == null || value.trim().isEmpty) {
      return l10n.requiredField(fieldName);
    }
    return null;
  }

  String _categoryLabel(AppLocalizations l10n, String category) =>
      switch (category) {
        'Phones' => l10n.phones,
        'Keys' => l10n.keys,
        'Tech' => l10n.tech,
        'Wallets' => l10n.wallets,
        'Bags' => l10n.bags,
        'Documents' => l10n.documents,
        'Clothing' => l10n.clothing,
        'Other' => l10n.other,
        _ => category,
      };

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image == null) return;

    final bytes = await image.readAsBytes();
    if (!mounted) return;
    setState(() => _selectedImageBytes = bytes);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: _dateFound ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme,
        ),
        child: child!,
      ),
    );

    if (selected != null) {
      setState(() {
        _dateFound = selected;
        _dateController.text = MaterialLocalizations.of(
          context,
        ).formatMediumDate(selected);
      });
    }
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

    if (_dateFound == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.pleaseSelectDateFound)));
      return;
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(l10n.foundItemSubmitted),
        content: Text(
          l10n.foundItemSubmittedMessage,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pushReplacementNamed(context, '/community-browse');
            },
            child: Text(
              l10n.ok,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _photoArea() {
    return InkWell(
      onTap: _pickImage,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 150,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: _selectedImageBytes == null
            ? CustomPaint(
                painter: _DashedBorderPainter(
                  Theme.of(context).colorScheme.primary,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_a_photo_outlined,
                      size: 38,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context).addPhoto,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  Image.memory(_selectedImageBytes!, fit: BoxFit.cover),
                  Align(
                    alignment: AlignmentDirectional.bottomEnd,
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.authBackground.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
      ),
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
        leading: const CustomBackButton(),
        title: Text(l10n.postFoundItem),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
            children: [
              _photoArea(),
              const SizedBox(height: 24),
              Text(
                l10n.category,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categories.map((category) {
                  final isSelected = _selectedCategory == category;
                  return ChoiceChip(
                    label: Text(_categoryLabel(l10n, category)),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => _selectedCategory = category);
                    },
                    selectedColor: Theme.of(context).colorScheme.primary,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    side: BorderSide(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outline,
                    ),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 22),
              CustomTextField(
                controller: _nameController,
                label: l10n.itemName,
                hint: l10n.carKeysRedTag,
                validator: (value) =>
                    _requiredValue(value, l10n.itemName, l10n),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _locationController,
                label: l10n.whereDidYouFindIt,
                hint: l10n.communityLocationHint,
                validator: (value) =>
                    _requiredValue(value, l10n.location, l10n),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _communityNameController,
                label: l10n.communityName,
                hint: l10n.exampleEnsiaCampus,
                validator: (value) =>
                    _requiredValue(value, l10n.communityName, l10n),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _dateController,
                label: l10n.dateFound,
                hint: l10n.dateFormatHint,
                readOnly: true,
                onTap: _pickDate,
                suffixIcon: Icon(
                  Icons.calendar_today,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descriptionController,
                label: l10n.description,
                hint: l10n.itemDescriptionHint,
                maxLines: 4,
                validator: (value) =>
                    _requiredValue(value, l10n.description, l10n),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.yourContactInfo,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _finderNameController,
                label: l10n.name,
                hint: l10n.yourName,
                validator: (value) => _requiredValue(value, l10n.name, l10n),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _contactController,
                label: l10n.phoneOrEmailShort,
                hint: l10n.ownerContactHint,
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                    _requiredValue(value, l10n.phoneOrEmailShort, l10n),
              ),
              const SizedBox(height: 24),
              PrimaryButton(text: l10n.postFoundItemAction, onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const dashWidth = 7.0;
    const dashSpace = 5.0;
    final rect = Offset.zero & size;

    void drawDashedLine(Offset start, Offset end) {
      final dx = end.dx - start.dx;
      final dy = end.dy - start.dy;
      final normalizedLength = dx == 0 ? dy.abs() : dx.abs();
      var distance = 0.0;
      while (distance < normalizedLength) {
        final next = (distance + dashWidth).clamp(0.0, normalizedLength);
        final startRatio = distance / normalizedLength;
        final endRatio = next / normalizedLength;
        canvas.drawLine(
          Offset(start.dx + dx * startRatio, start.dy + dy * startRatio),
          Offset(start.dx + dx * endRatio, start.dy + dy * endRatio),
          paint,
        );
        distance = next + dashSpace;
      }
    }

    drawDashedLine(rect.topLeft, rect.topRight);
    drawDashedLine(rect.topRight, rect.bottomRight);
    drawDashedLine(rect.bottomRight, rect.bottomLeft);
    drawDashedLine(rect.bottomLeft, rect.topLeft);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
