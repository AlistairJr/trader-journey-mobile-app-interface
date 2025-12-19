import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTheme.bodyMediumStyle.copyWith(
        color: AppTheme.textSecondaryColor,
      ),
    );
  }
}