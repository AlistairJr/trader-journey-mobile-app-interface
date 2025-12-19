// lib/features/auth/login/widgets/footer_text.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterText extends StatelessWidget {
  const FooterText({super.key});

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // Gérer l'erreur si l'URL ne peut pas être lancée
      debugPrint('Impossible de lancer $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: AppTheme.spacingLarge.h),
      child: Text.rich(
        TextSpan(
          text: 'En vous inscrivant, vous acceptez ',
          style: TextStyle(
            color: AppTheme.textSecondaryColor,
            fontSize: AppTheme.bodyMedium.sp,
            fontFamily: 'Poppins',
            height: 1.5,
          ),
          children: [
            // Lien Conditions de service
            WidgetSpan(
              child: GestureDetector(
                onTap: () => _launchURL('https://example.com/terms'),
                child: Text(
                  'les conditions de service',
                  style: TextStyle(
                    color: AppTheme.textPrimaryColor,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: AppTheme.textPrimaryColor,
                    fontSize: AppTheme.bodyMedium.sp,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
            const TextSpan(text: ' et '),
            // Lien Accord sur le traitement des données
            WidgetSpan(
              child: GestureDetector(
                onTap: () => _launchURL('https://example.com/privacy'),
                child: Text(
                  "l'accord sur le traitement des données.",
                  style: TextStyle(
                    color: AppTheme.textPrimaryColor,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: AppTheme.textPrimaryColor,
                    fontSize: AppTheme.bodyMedium.sp,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}