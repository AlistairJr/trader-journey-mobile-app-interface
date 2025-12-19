import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class CalendrierAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String userName;
  final VoidCallback onMenuPressed;
  final VoidCallback onNotificationPressed;
  final VoidCallback onSettingsPressed;

  const CalendrierAppBar({
    super.key,
    required this.userName,
    required this.onMenuPressed,
    required this.onNotificationPressed,
    required this.onSettingsPressed,
  });

  @override
  Size get preferredSize => Size.fromHeight(56.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.backgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.menu, color: AppTheme.textPrimaryColor),
        onPressed: onMenuPressed,
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            userName,
            style: AppTheme.h5,
          ),
        ],
      ),
      
    );
  }
}