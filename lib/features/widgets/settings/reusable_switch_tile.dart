import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class ReusableSwitchTile extends StatelessWidget {
  final IconData? leading;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const ReusableSwitchTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      secondary: leading != null ? Icon(leading, color: AppTheme.textSecondaryColor) : null,
      title: Text(title, style: AppTheme.bodyMediumStyle),
      subtitle: subtitle != null ? Text(subtitle!, style: AppTheme.bodySmallSecondary) : null,
      value: value,
      activeThumbColor: AppTheme.primaryColor,
      onChanged: onChanged,
      contentPadding: EdgeInsets.symmetric(horizontal: AppTheme.spacing16),
    );
  }
}