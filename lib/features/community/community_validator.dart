import 'package:hello_ensia/l10n/generated/app_localizations.dart';

class CommunityValidator {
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

  static String? phone(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.phoneRequired;
    }
    if (value.trim().length < 7) {
      return l10n.validPhoneRequired;
    }
    return null;
  }
}
