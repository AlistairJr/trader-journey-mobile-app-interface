// lib/features/auth/login/widgets/remember_me_section.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class RememberMeSection extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final VoidCallback onForgotPasswordTap;

  const RememberMeSection({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onForgotPasswordTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column( 
      crossAxisAlignment: CrossAxisAlignment.start, // Alignement à gauche
      children: [

        SizedBox(height: AppTheme.spacingMedium.h), // Espacement entre les deux éléments

        // Lien Mot de passe oublié
        GestureDetector(
          onTap: onForgotPasswordTap,
          child: Text(
            'Mot de passe oublié ?',
            style: TextStyle(
              color: AppTheme.primaryColor,
              fontSize: AppTheme.bodyMedium.sp,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ],
    );
  }
}