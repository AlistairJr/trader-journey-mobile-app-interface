import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class SuccessDialog extends StatelessWidget {
  final String userName;
  final VoidCallback onConfirm;

  const SuccessDialog({
    super.key,
    required this.userName,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppTheme.spacing32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icône de succès
            Container(
              width: 80.w,
              height: 80.w,
              decoration: BoxDecoration(
                color: AppTheme.successColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                size: 48.w,
                color: AppTheme.successColor,
              ),
            ),
            
            SizedBox(height: AppTheme.spacing24),
            
            // Message de bienvenue
            Text(
              'Hello $userName',
              style: AppTheme.h4,
            ),
            
            SizedBox(height: AppTheme.spacing8),
            
            Text(
              'Votre compte a été créé avec succès.',
              textAlign: TextAlign.center,
              style: AppTheme.bodyMediumStyle.copyWith(
                color: AppTheme.textSecondaryColor,
              ),
            ),
            
            SizedBox(height: AppTheme.spacing24),
            
            // Bouton OK
            SizedBox(
              width: double.infinity,
              height: 56.h,
              child: ElevatedButton(
                onPressed: onConfirm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.successColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Ok',
                  style: AppTheme.buttonStyle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}