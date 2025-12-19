// lib/features/auth/login/widgets/social_auth_section.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class SocialAuthSection extends StatelessWidget {
  const SocialAuthSection({super.key});

  // Composant pour les boutons sociaux
  Widget _buildSocialButton(
      {required String text,
      required String iconPath,
      required VoidCallback onTap}) {
    return Expanded(
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: AppTheme.spacingMedium.h,
          ),
          backgroundColor: AppTheme.surfaceColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          ),
          side: const BorderSide(
            color: AppTheme.dividerColor, // Bordure fine grise
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              iconPath, // Chemin vers votre icône (Google, Apple)
              width: 24.w,
              height: 24.w,
            ),
            SizedBox(width: AppTheme.spacingSmall.w),
            Text(
              text,
              style: TextStyle(
                color: AppTheme.textPrimaryColor,
                fontSize: AppTheme.bodyLarge.sp,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: AppTheme.spacingLarge.h),
          child: Row(
            children: [
              const Expanded(child: Divider(color: AppTheme.dividerColor)),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingMedium.w),
                child: Text(
                  'Ou se connecter avec',
                  style: TextStyle(
                    color: AppTheme.textSecondaryColor,
                    fontSize: AppTheme.bodyMedium.sp,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              const Expanded(child: Divider(color: AppTheme.dividerColor)),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSocialButton(
              text: 'Google',
              iconPath: 'assets/icons/google_icon.png', // À ajuster
              onTap: () => print('Connexion Google'),
            ),
            SizedBox(width: AppTheme.spacingMedium.w),
            _buildSocialButton(
              text: 'Apple',
              iconPath: 'assets/icons/apple_icon.png', // À ajuster
              onTap: () => print('Connexion Apple'),
            ),
          ],
        ),
      ],
    );
  }
}