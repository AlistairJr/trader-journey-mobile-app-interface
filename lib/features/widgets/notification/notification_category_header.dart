// ==================== notification_category_header.dart ====================
import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class NotificationCategoryHeader extends StatelessWidget {
  final String title;

  const NotificationCategoryHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppTheme.spacing4,
        bottom: AppTheme.spacing12,
        top: AppTheme.spacing16,
      ),
      child: Text(
        title,
        style: AppTheme.bodySmallSecondary.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}