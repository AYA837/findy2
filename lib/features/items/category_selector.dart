import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/app_colors.dart';

class CategorySelector extends StatelessWidget {
  final String? selected;
  final ValueChanged<String> onSelected;

  const CategorySelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  static const categories = <String>[
    'Phones',
    'Keys',
    'Tech',
    'Wallets and cards',
    'Bags',
    'Documents',
    'Clothing',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categories.map((category) {
        final isSelected = selected == category;
        return ChoiceChip(
          label: Text(category),
          selected: isSelected,
          onSelected: (_) => onSelected(category),
          selectedColor: Theme.of(context).colorScheme.primary,
          backgroundColor: AppColors.isLight(context)
              ? AppColors.lightSecondarySurface
              : AppColors.authCard,
          side: BorderSide(
            color: isSelected
                ? (AppColors.isLight(context)
                    ? AppColors.lightPrimaryPlum
                    : AppColors.authAccent)
                : AppColors.borderFor(context),
          ),
          labelStyle: TextStyle(
            color: isSelected
                ? Theme.of(context).colorScheme.onPrimary
                : AppColors.textSecondaryFor(context),
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }).toList(),
    );
  }
}
