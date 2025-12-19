import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const SettingsCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      margin: EdgeInsets.zero,
      child: Column(
        children: children,
      ),
    );
  }
}