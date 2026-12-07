import 'package:hello_ensia/l10n/generated/app_localizations.dart';

class LostItemValidator {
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
}
