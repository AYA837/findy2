import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hello_ensia/core/config/app_settings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    this.initialName = 'Amira mehaj',
    this.preferencesOnly = false,
  });

  final String initialName;
  final bool preferencesOnly;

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

  Future<void> _updateThemeMode(ThemeMode themeMode) async {
    final settings = _settings;
    if (settings == null) return;

    final l10n = AppLocalizations.of(context);

    try {
      await settings.updateThemeMode(themeMode);
    } on StateError {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.themeSaveError)));
    } on PlatformException {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.themeSaveError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = _settings;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: colors.onSurface,
        title: Text(l10n.settings),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 12, 24, 28),
          children: [
            if (!widget.preferencesOnly)
              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _pickPhoto,
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 54,
                            backgroundColor: colors.primary,
                            backgroundImage: _selectedPhoto == null
                                ? null
                                : MemoryImage(_selectedPhoto!),
                            child: _selectedPhoto == null
                                ? Icon(
                                    Icons.person,
                                    color: colors.onPrimary,
                                    size: 52,
                                  )
                                : null,
                          ),
                          PositionedDirectional(
                            end: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.all(9),
                              decoration: BoxDecoration(
                                color: colors.surface,
                                shape: BoxShape.circle,
                                border: Border.fromBorderSide(
                                  BorderSide(color: colors.secondary),
                                ),
                              ),
                              child: Icon(
                                Icons.photo_camera_outlined,
                                color: colors.secondary,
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
                        foregroundColor: colors.secondary,
                      ),
                    ),
                  ],
                ),
              ),

            if (!widget.preferencesOnly) const SizedBox(height: 24),

            if (!widget.preferencesOnly)
              _SettingsSection(
                title: l10n.profile,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.fullName,
                      style: TextStyle(
                        color: colors.onSurfaceVariant,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      style: TextStyle(color: colors.onSurface),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: colors.surface,
                        hintText: l10n.enterYourName,
                        hintStyle: TextStyle(color: colors.onSurfaceVariant),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: colors.outline),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: colors.outline),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: colors.primary),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _saveName,
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.primary,
                          foregroundColor: colors.onPrimary,
                        ),
                        child: Text(l10n.saveName),
                      ),
                    ),
                  ],
                ),
              ),

            if (!widget.preferencesOnly) const SizedBox(height: 16),

            _SettingsSection(
              title: l10n.language,
              child: DropdownButtonFormField<Locale>(
                initialValue: settings?.locale ?? const Locale('en'),
                dropdownColor: colors.surface,
                style: TextStyle(color: colors.onSurface),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: colors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: colors.outline),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: colors.outline),
                  ),
                ),
                items: [
                  DropdownMenuItem(
                    value: const Locale('en'),
                    child: Text(l10n.english),
                  ),
                  DropdownMenuItem(
                    value: const Locale('fr'),
                    child: Text(l10n.french),
                  ),
                  DropdownMenuItem(
                    value: const Locale('ar'),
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
                  foregroundColor: colors.onSurfaceVariant,
                  selectedForegroundColor: colors.onPrimary,
                  selectedBackgroundColor: colors.primary,
                  side: BorderSide(color: colors.outline),
                ),
                segments: [
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: const Icon(Icons.dark_mode_outlined),
                    label: Text(l10n.dark),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: const Icon(Icons.light_mode_outlined),
                    label: Text(l10n.light),
                  ),
                ],
                selected: {settings?.themeMode ?? ThemeMode.dark},
                onSelectionChanged: settings == null
                    ? null
                    : (selection) => _updateThemeMode(selection.first),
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
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: colors.onSurface,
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
