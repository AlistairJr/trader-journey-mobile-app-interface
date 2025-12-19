import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class CurrencyDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;
  final List<String> currencies;

  const CurrencyDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    this.currencies = const ['Dollar (\$)', 'Euro (€)', 'CFA (XAF)'],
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
      items: currencies
          .map((c) => DropdownMenuItem(
                value: c,
                child: Text(c, style: AppTheme.bodyMediumStyle),
              ))
          .toList(),
      onChanged: onChanged,
      icon: Icon(Icons.arrow_drop_down, color: AppTheme.textSecondaryColor),
    );
  }
}