import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class OnboardingNavigationButtons extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const OnboardingNavigationButtons({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (currentPage > 0)
          TextButton(
            onPressed: onPrevious,
            child: Text(
              'Précédent',
              style: AppTheme.bodyLargeStyle.copyWith(
                color: AppTheme.textTertiaryColor,
              ),
            ),
          )
        else
          SizedBox(width: 80.w),
        ElevatedButton(
          onPressed: onNext,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryColor,
            padding: EdgeInsets.symmetric(
              horizontal: AppTheme.spacing32,
              vertical: AppTheme.spacing12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            ),
          ),
          child: Text(
            currentPage == totalPages - 1 ? 'Terminer' : 'Suivant',
            style: AppTheme.buttonStyle,
          ),
        ),
      ],
    );
  }
}
