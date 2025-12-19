import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class PeriodSelector extends StatelessWidget {
  final DateTime startDate;
  final DateTime endDate;
  final VoidCallback onTap;

  const PeriodSelector({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Période',
          style: AppTheme.bodyMediumStyle.copyWith(
            color: AppTheme.textSecondaryColor,
          ),
        ),
        SizedBox(height: AppTheme.spacing12),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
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
                Icon(
                  Icons.calendar_today,
                  color: AppTheme.primaryColor,
                  size: 18.w,
                ),
                SizedBox(width: AppTheme.spacing12),
                Text(
                  DateFormat('dd MMM yyyy', 'fr_FR').format(startDate),
                  style: AppTheme.bodySmallStyle.copyWith(
                    color: AppTheme.textPrimaryColor,
                  ),
                ),
                // espace ajouté avant la flèche
                SizedBox(width: AppTheme.spacing32),
                Icon(
                  Icons.arrow_forward,
                  color: AppTheme.textSecondaryColor,
                  size: 16.w,
                ),
                // espace ajouté après la flèche
                SizedBox(width: AppTheme.spacing32),
                Icon(
                  Icons.calendar_today,
                  color: AppTheme.primaryColor,
                  size: 18.w,
                ),
                SizedBox(width: AppTheme.spacing12),
                Text(
                  DateFormat('dd MMM yyyy', 'fr_FR').format(endDate),
                  style: AppTheme.bodySmallStyle.copyWith(
                    color: AppTheme.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}