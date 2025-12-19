import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class AccountTypeDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;
  final List<String> types;

  const AccountTypeDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    this.types = const ['Démo', 'Réel'],
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      style: AppTheme.bodyMediumStyle,
      dropdownColor: AppTheme.surfaceColor,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppTheme.surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppTheme.spacing16,
          vertical: AppTheme.spacing12,
        ),
      ),
      items: types
          .map((t) => DropdownMenuItem(
                value: t,
                child: Text(t, style: AppTheme.bodyMediumStyle),
              ))
          .toList(),
      onChanged: onChanged,
      icon: Icon(Icons.arrow_drop_down, color: AppTheme.textSecondaryColor),
    );
  }
}