import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class CountryDropdown extends StatelessWidget {
  final String value;
  final Function(String?) onChanged;

  const CountryDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showCountryPicker(
          context: context,
          showPhoneCode: false,
          countryListTheme: CountryListThemeData(
            backgroundColor: AppTheme.backgroundColor,
            bottomSheetHeight: 500,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppTheme.radiusMedium),
              topRight: Radius.circular(AppTheme.radiusMedium),
            ),
            inputDecoration: InputDecoration(
              labelText: 'Rechercher',
              hintText: 'Rechercher un pays',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: AppTheme.surfaceColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                borderSide: BorderSide.none,
              ),
            ),
            textStyle: AppTheme.bodyMediumStyle,
          ),
          onSelect: (Country country) {
            onChanged(country.name);
          },
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppTheme.spacing16,
          vertical: AppTheme.spacing12,
        ),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                value.isEmpty ? 'Sélectionner un pays' : value,
                style: AppTheme.bodyMediumStyle.copyWith(
                  color: value.isEmpty 
                      ? AppTheme.textSecondaryColor 
                      : AppTheme.textPrimaryColor,
                ),
              ),
            ),
            Icon(Icons.arrow_drop_down, color: AppTheme.textSecondaryColor),
          ],
        ),
      ),
    );
  }
}