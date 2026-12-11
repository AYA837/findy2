import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';

class AppStyles {
  static InputDecoration inputDecoration({
    BuildContext? context,
    required String label,
    String? hint,
  }) {
    final isLight =
        context != null && Theme.of(context).brightness == Brightness.light;
    final fill = isLight ? AppColors.lightSurface : AppColors.authInput;
    final text = isLight
        ? AppColors.lightTextSecondary
        : AppColors.authSecondaryText;
    final border = isLight ? AppColors.lightBorder : AppColors.authBorder;
    final focused = isLight
        ? AppColors.lightPrimaryPlum
        : AppColors.authAccent;
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: fill,
      labelStyle: TextStyle(color: text),
      hintStyle: TextStyle(color: text),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: focused, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }
}
