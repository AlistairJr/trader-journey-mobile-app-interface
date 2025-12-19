// lib/features/auth/login/login_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Import des fichiers de l'application
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/core/routing/app_router.dart';
import 'package:trader_jorney/core/services/auth_services.dart';
// Import des composants
import 'package:trader_jorney/features/widgets/login/login_header.dart';
import 'package:trader_jorney/features/widgets/auth_input_field.dart';
import 'package:trader_jorney/features/widgets/login/remember_me_section.dart';
import 'package:trader_jorney/features/widgets/login/sign_in_button.dart';
import 'package:trader_jorney/features/widgets/social_auth_section.dart';
import 'package:trader_jorney/features/widgets/footer_text.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  bool _rememberMe = false;
  bool _isLoading = false;
  String? _generalError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  //================================================================//
  // Methods
  //================================================================//

  // Gestion de la connexion
  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        _generalError = null;
      });

      try {
        final userCredential = await _authService.signInWithCredentials(
          _emailController.text.trim(),
          _passwordController.text,
        );
        
        if (userCredential.user != null && mounted) {
          // Connexion réussie
          AppRouter.goToHome(context);
        }
      } catch (e) {
        print("Erreur de connexion détaillée: $e");
        if (mounted) {
          setState(() {
            _isLoading = false;
            _generalError = e.toString().replaceAll('Exception: ', '');
          });
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }


  //================================================================//
  // Widget
  //================================================================//

  // Widget d'affichage de l'erreur générale
  Widget _buildGeneralError() {
    if (_generalError == null) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppTheme.spacingMedium.w, vertical: AppTheme.spacingMedium.h),
      margin: EdgeInsets.only(bottom: AppTheme.spacingLarge.h),
      decoration: BoxDecoration(
        color: const Color(0xFF3D1A1A),
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(color: AppTheme.errorColor.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: AppTheme.errorColor, size: 20),
          SizedBox(width: AppTheme.spacingSmall.w),
          Expanded(
            child: Text(
              _generalError!,
              style: TextStyle(
                color: AppTheme.errorColor,
                fontSize: AppTheme.bodyMedium.sp,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppTheme.spacingLarge.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. En-tête (Logo, Titre, S'inscrire)
                LoginHeader(
                  onSignUpTap: () => AppRouter.goToRegister(context),
                ),

                SizedBox(height: AppTheme.spacingLarge.h),

                // 2. Message d'Erreur Générale
                _buildGeneralError(),

                // 3. Champ Email
                AuthInputField(
                  controller: _emailController,
                  label: 'Email',
                  hintText: 'example@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez entrer votre email.';
                    }
                    if (!value.contains('@')) {
                      return 'Email invalide.';
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppTheme.spacingMedium.h),

                // 4. Champ Mot de passe
                AuthInputField(
                  controller: _passwordController,
                  label: 'Mot de passe',
                  hintText: 'Veuillez entrer votre mot de passe',
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez entrer votre mot de passe.';
                    }
                    if (value.length < 6) {
                      return 'Doit contenir au moins 6 caractères.';
                    }
                    return null;
                  },
                ),
                SizedBox(height: AppTheme.spacingMedium.h),

                // 5. Se souvenir de moi / Mot de passe oublié
                RememberMeSection(
                  value: _rememberMe,
                  onChanged: (newValue) =>
                      setState(() => _rememberMe = newValue),
                  onForgotPasswordTap: () => AppRouter.goToForgotPassword(context),
                ),
                SizedBox(height: AppTheme.spacingLarge.h),

                // 6. Bouton de Connexion
                SignInButton(
                  isLoading: _isLoading,
                  onPressed: _isLoading ? null : _handleLogin,
                ),

                SizedBox(height: AppTheme.spacingLarge.h),


                // 8. Texte de bas de page
                const FooterText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}