// lib/features/auth/login/widgets/login_header.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class LoginHeader extends StatelessWidget {
  final VoidCallback onSignUpTap;

  const LoginHeader({
    super.key,
    required this.onSignUpTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Image de fond en arrière-plan
          Positioned(
            top: -80.r,
            right: -30.r,
              child: Image.asset(
                'assets/icons/header_bg.png',
                width: 320.r,
                height: 320.r,
                fit: BoxFit.contain,
              ),
          ),
          
          // Contenu principal
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo et titre sur la même ligne
              Row(
                children: [
                  Image.asset(
                    'assets/icons/logo.png',
                    width: 32.w,
                    height: 32.w,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Trading journey',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              
              // Titre principal
              Text(
                'Connexion à votre\ncompte',
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                  height: 1.2,
                ),
              ),
              SizedBox(height: 16.h),
              
              // Lien d'inscription
              Row(
                children: [
                  Text(
                    "Vous n'avez pas de compte ? ",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey[400],
                      fontFamily: 'Poppins',
                    ),
                  ),
                  GestureDetector(
                    onTap: onSignUpTap,
                    child: Text(
                      's\'inscrire',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.primaryColor,
                        fontFamily: 'Poppins',
                        decoration: TextDecoration.underline,
                        decorationColor: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}