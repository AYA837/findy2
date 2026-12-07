import 'package:hello_ensia/l10n/generated/app_localizations.dart';

class AuthValidator {
  static String? requiredValue(
    String? value,
    String fieldName,
    AppLocalizations l10n,
  ) {
    if (value == null || value.trim().isEmpty) {
      return l10n.requiredField(fieldName);
    }
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.emailRequired;
    final emailPattern = RegExp(r'^[\w.-]+@[\w.-]+\.[A-Za-z]{2,}$');
    if (!emailPattern.hasMatch(value.trim())) return l10n.validEmailRequired;
    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) return l10n.passwordRequired;
    return null;
  }

  static String? phone(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.phoneRequired;
    if (value.trim().length < 7) return l10n.validPhoneRequired;
    return null;
  }
}
