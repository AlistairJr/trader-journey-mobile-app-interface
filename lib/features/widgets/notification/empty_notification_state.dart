// ==================== empty_notification_state.dart ====================
import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class EmptyNotificationState extends StatelessWidget {
  const EmptyNotificationState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none_outlined,
            size: 120,
            color: AppTheme.textSecondaryColor.withOpacity(0.3),
          ),
          SizedBox(height: AppTheme.spacing16),
          Text(
            'Aucune notifications',
            style: AppTheme.bodyMediumSecondary,
          ),
        ],
      ),
    );
  }
}
