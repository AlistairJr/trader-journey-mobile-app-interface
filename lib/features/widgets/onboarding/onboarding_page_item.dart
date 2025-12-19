import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import '../../models/onboarding_content.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingContent content;

  const OnboardingPageItem({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppTheme.spacing24),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RepaintBoundary(
              child: SvgPicture.asset(
                content.image,
                width: 220.w,
                height: 220.w,
                fit: BoxFit.contain,
                placeholderBuilder: (context) => SizedBox(
                  width: 220.w,
                  height: 220.w,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 48.h),
            Text(
              content.title,
              style: AppTheme.h2.copyWith(color: AppTheme.primaryColor),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            Text(
              content.description,
              style: AppTheme.bodyLargeStyle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
