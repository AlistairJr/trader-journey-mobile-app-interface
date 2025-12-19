import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class CountrySelector extends StatelessWidget {
  final String selectedCountry;
  final VoidCallback onTap;

  const CountrySelector({
    super.key,
    required this.selectedCountry,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
          children: [
            Text(
              '🇫🇷',
              style: TextStyle(fontSize: 24.sp),
            ),
            SizedBox(width: AppTheme.spacing12),
            Text(
              selectedCountry,
              style: AppTheme.bodyMediumStyle,
            ),
            const Spacer(),
            Icon(
              Icons.arrow_drop_down,
              color: AppTheme.textPrimaryColor,
              size: AppTheme.iconMedium,
            ),
          ],
        ),
      ),
    );
  }
}
