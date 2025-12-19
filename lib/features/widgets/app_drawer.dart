import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class AppDrawer extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String currentRoute;
  final Function(String) onNavigate;

  const AppDrawer({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.currentRoute,
    required this.onNavigate,
  });

  bool _isActive(String route) {
    // active si la route courante est exactement la route ou une sous-route
    return currentRoute == route || currentRoute.startsWith('$route/');
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.backgroundColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  userName,
                  style: AppTheme.h4,
                ),
                SizedBox(height: 4.h),
                Text(
                  userEmail,
                  style: AppTheme.bodyMediumStyle.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
          _DrawerItem(
            icon: Icons.home_outlined,
            title: 'Accueil',
            isActive: _isActive('/home'),
            onTap: () => onNavigate('/home'),
          ),
          _DrawerItem(
            icon: Icons.show_chart,
            title: 'Bilan',
            isActive: _isActive('/bilan'),
            onTap: () => onNavigate('/bilan'),
          ),
          _DrawerItem(
            icon: Icons.history,
            title: 'Historique',
            isActive: _isActive('/historique'),
            onTap: () => onNavigate('/historique'),
          ),
          _DrawerItem(
            icon: Icons.trending_up,
            title: 'Progression',
            isActive: _isActive('/progression'),
            onTap: () => onNavigate('/progression'),
          ),
          _DrawerItem(
            icon: Icons.calendar_today_outlined,
            title: 'Calendrier',
            trailing: '5+',
            isActive: _isActive('/calendrier'),
            onTap: () => onNavigate('/calendrier'),
          ),
          _DrawerItem(
            icon: Icons.track_changes,
            title: 'Objectif',
            isActive: _isActive('/objectif'),
            onTap: () => onNavigate('/objectif'),
          ),
          Divider(color: AppTheme.dividerColor),
          _DrawerItem(
            icon: Icons.support_agent_outlined,
            title: 'Support',
            isActive: _isActive('/support'),
            onTap: () => onNavigate('/support'),
          ),
          _DrawerItem(
            icon: Icons.logout,
            title: 'Se déconnecter',
            textColor: AppTheme.errorColor,
            isActive: false,
            onTap: () => onNavigate('/logout'),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final String? trailing;
  final Color? textColor;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    this.isActive = false,
    this.trailing,
    this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveTextColor = isActive ? AppTheme.primaryColor : (textColor ?? AppTheme.textPrimaryColor);
    final Color effectiveIconColor = isActive ? AppTheme.primaryColor : (textColor ?? AppTheme.textSecondaryColor);

    return InkWell(
      onTap: onTap,
      child: Container(
        color: isActive ? AppTheme.surfaceColor : Colors.transparent,
        padding: EdgeInsets.symmetric(vertical: AppTheme.spacing8, horizontal: AppTheme.spacing12),
        child: Row(
          children: [
            // barre d'indication active
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: isActive ? AppTheme.primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(width: AppTheme.spacing12),
            Icon(icon, color: effectiveIconColor),
            SizedBox(width: AppTheme.spacing12),
            Expanded(
              child: Text(
                title,
                style: AppTheme.bodyMediumStyle.copyWith(
                  color: effectiveTextColor,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ),
            if (trailing != null)
              Text(
                trailing!,
                style: AppTheme.bodySmallStyle.copyWith(
                  color: AppTheme.textSecondaryColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}