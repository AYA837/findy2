import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hello_ensia/core/config/app_settings.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, this.initialName = 'Amira mehaj'});

  final String initialName;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _nameController = TextEditingController();
  AppSettings? _settings;
  Uint8List? _selectedPhoto;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final settings = AppSettingsScope.maybeOf(context);
    if (!_isInitialized && settings != null) {
      _settings = settings;
      _nameController.text = settings.hasCustomFullName
          ? settings.fullName
          : widget.initialName;
      _selectedPhoto = settings.profilePhoto;
      _isInitialized = true;
    } else if (!_isInitialized) {
      _nameController.text = widget.initialName;
      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image == null) return;

    final bytes = await image.readAsBytes();
    if (!mounted) return;
    setState(() => _selectedPhoto = bytes);
    _settings?.updateProfilePhoto(bytes);
  }

  void _saveName() {
    final l10n = AppLocalizations.of(context);
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.pleaseEnterYourName)));
      return;
    }

    _settings?.updateFullName(name);
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = _settings;

    return Scaffold(
      backgroundColor: AppColors.authBackground,
      appBar: AppBar(
        backgroundColor: AppColors.authBackground,
        foregroundColor: AppColors.authText,
        title: Text(l10n.settings),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 12, 24, 28),
          children: [
            Center(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _pickPhoto,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 54,
                          backgroundColor: AppColors.authPrimary,
                          backgroundImage: _selectedPhoto == null
                              ? null
                              : MemoryImage(_selectedPhoto!),
                          child: _selectedPhoto == null
                              ? const Icon(
                                  Icons.person,
                                  color: AppColors.authText,
                                  size: 52,
                                )
                              : null,
                        ),
                        PositionedDirectional(
                          end: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(9),
                            decoration: const BoxDecoration(
                              color: AppColors.authCard,
                              shape: BoxShape.circle,
                              border: Border.fromBorderSide(
                                BorderSide(color: AppColors.authAccent),
                              ),
                            ),
                            child: const Icon(
                              Icons.photo_camera_outlined,
                              color: AppColors.authAccent,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: _pickPhoto,
                    icon: const Icon(Icons.photo_library_outlined),
                    label: Text(l10n.changePhoto),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.authAccent,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _SettingsSection(
              title: l10n.profile,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.fullName,
                    style: TextStyle(
                      color: AppColors.authSecondaryText,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    style: const TextStyle(color: AppColors.authText),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.authInput,
                      hintText: l10n.enterYourName,
                      hintStyle: const TextStyle(
                        color: AppColors.authSecondaryText,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: AppColors.authBorder),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: AppColors.authBorder),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: AppColors.authAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _saveName,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.authPrimary,
                        foregroundColor: AppColors.authText,
                      ),
                      child: Text(l10n.saveName),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _SettingsSection(
              title: l10n.language,
              child: DropdownButtonFormField<Locale>(
                initialValue: settings?.locale ?? const Locale('en'),
                dropdownColor: AppColors.authCard,
                style: const TextStyle(color: AppColors.authText),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.authInput,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.authBorder),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.authBorder),
                  ),
                ),
                items: [
                  DropdownMenuItem(
                    value: Locale('en'),
                    child: Text(l10n.english),
                  ),
                  DropdownMenuItem(
                    value: Locale('fr'),
                    child: Text(l10n.french),
                  ),
                  DropdownMenuItem(
                    value: Locale('ar'),
                    child: Text(l10n.arabic),
                  ),
                ],
                onChanged: settings == null
                    ? null
                    : (locale) async {
                        if (locale == null) return;
                        try {
                          await settings.updateLocale(locale);
                        } on StateError {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.languageSaveError)),
                          );
                        } on PlatformException {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.languageSaveError)),
                          );
                        }
                      },
              ),
            ),
            const SizedBox(height: 16),
            _SettingsSection(
              title: l10n.theme,
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                style: SegmentedButton.styleFrom(
                  foregroundColor: AppColors.authSecondaryText,
                  selectedForegroundColor: AppColors.authText,
                  selectedBackgroundColor: AppColors.authPrimary,
                  side: const BorderSide(color: AppColors.authBorder),
                ),
                segments: [
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: Icon(Icons.dark_mode_outlined),
                    label: Text(l10n.dark),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: Icon(Icons.light_mode_outlined),
                    label: Text(l10n.light),
                  ),
                ],
                selected: {settings?.themeMode ?? ThemeMode.dark},
                onSelectionChanged: settings == null
                    ? null
                    : (selection) => settings.updateThemeMode(selection.first),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.authCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.authBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.authText,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
