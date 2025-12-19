import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/core/routing/app_router.dart';
import 'package:trader_jorney/features/widgets/auth_input_field.dart';
import 'package:trader_jorney/features/widgets/forgot_password/forgot_password_header.dart';
import 'package:trader_jorney/core/services/auth_services.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  String? _generalError;

  //================================================================//
  // Methods
  //================================================================//

  // Dispose
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  // Send Reset Password Email
  Future<void> _sendResetPasswordEmail() async {
    try {
      await _authService.sendPasswordResetEmail(_emailController.text);
      AppRouter.goToAuth(context);
    } catch (e) {
      setState(() {
        _isLoading = false;
        _generalError = 'Une erreur est survenue. Veuillez réessayer.';
      });
    }
  }

  //================================================================//
  // Widget
  //================================================================//

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppTheme.spacing24,
            AppTheme.spacing24,
            AppTheme.spacing24,
            AppTheme.spacing24 + bottomInset,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header avec image de fond (maintenu dans le scroll)
              ForgotPasswordHeader(
                onSignInTap: () {
                  AppRouter.goToAuth(context);
                },
              ),

              SizedBox(height: AppTheme.spacing24),

              // Description
              Text(
                'Un lien de réinitialisation du mot de passe sera envoyé à l\'adresse email ci-dessous.',
                style: AppTheme.bodyMediumStyle.copyWith(
                  color: AppTheme.textSecondaryColor,
                ),
              ),

              SizedBox(height: AppTheme.spacing8),

              // Champ Email
              AuthInputField(
                controller: _emailController,
                hintText: 'example@gmail.com',
                keyboardType: TextInputType.emailAddress,
                label: 'Email',
              ),

              SizedBox(height: AppTheme.spacing32),

              // Bouton Envoyer
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: () {
                    _sendResetPasswordEmail();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Envoyer',
                    style: AppTheme.buttonStyle,
                  ),
                ),
              ),

              SizedBox(height: AppTheme.spacing20),

              // Conditions de service
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppTheme.bodySmallStyle.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                    children: [
                      const TextSpan(text: 'En vous inscrivant, vous acceptez '),
                      TextSpan(
                        text: 'les conditions de service',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: AppTheme.textPrimaryColor,
                          fontSize: AppTheme.bodyMedium.sp,
                        ),
                      ),
                      const TextSpan(text: ' et\n'),
                      TextSpan(
                        text: 'l\'accord sur le traitement des données.',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: AppTheme.textPrimaryColor,
                          fontSize: AppTheme.bodyMedium.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: AppTheme.spacing24),
            ],
          ),
        ),
      ),
    );
  }
}