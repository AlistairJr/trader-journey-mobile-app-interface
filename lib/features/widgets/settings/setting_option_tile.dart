import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class SettingOptionTile extends StatelessWidget {
  final IconData? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const SettingOptionTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leading != null ? Icon(leading, color: AppTheme.textSecondaryColor) : null,
      title: Text(title, style: AppTheme.bodyMediumStyle),
      subtitle: subtitle != null ? Text(subtitle!, style: AppTheme.bodySmallSecondary) : null,
      trailing: trailing,
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: AppTheme.spacing16, vertical: AppTheme.spacing8),
    );
  }
}