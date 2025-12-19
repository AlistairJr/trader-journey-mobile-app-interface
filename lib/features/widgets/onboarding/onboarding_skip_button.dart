import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trader_jorney/core/routing/app_router.dart';
 
 class OnboardingSkipButton extends StatelessWidget {
   final VoidCallback onSkip;
 
   const OnboardingSkipButton({super.key, required this.onSkip});
 
   @override
   Widget build(BuildContext context) {
     return Align(
       alignment: Alignment.topRight,
       child: TextButton(
         onPressed: () async {
           final prefs = await SharedPreferences.getInstance();
           await prefs.setBool('hasSeenOnboarding', true);
           AppRouter.goToAuth(context);
         },
         style: TextButton.styleFrom(
           backgroundColor: AppTheme.primaryColor,
           padding: EdgeInsets.symmetric(
             horizontal: AppTheme.spacing24,
             vertical: AppTheme.spacing12,
           ),
           shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
           ),
         ),
         child: Text('Passer', style: AppTheme.buttonStyle),
       ),
     );
   }
 }
