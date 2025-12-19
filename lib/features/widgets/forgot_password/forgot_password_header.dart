import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class ForgotPasswordHeader extends StatelessWidget {
  final VoidCallback onSignInTap;

  const ForgotPasswordHeader({
    super.key,
    required this.onSignInTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240.h, // Augmentation de la hauteur pour la flèche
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
              // Flèche de retour
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppTheme.textPrimaryColor),
                  onPressed: () {
                    if (context.canPop()) {
                      context.pop();
                    }
                  },
                ),
              ),
              SizedBox(height: 12.h),
              
              // Titre principal
              Text(
                'Réinitialiser le mot\nde passe',
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                  height: 1.2,
                ),
              ),
              SizedBox(height: 16.h),
              
              // Lien de connexion
              Row(
                children: [
                  Text(
                    'Vous avez déjà un compte ? ',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey[400],
                      fontFamily: 'Poppins',
                    ),
                  ),
                  GestureDetector(
                    onTap: onSignInTap,
                    child: Text(
                      'Se connecter',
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
