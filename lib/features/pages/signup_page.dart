import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/core/routing/app_router.dart';
import 'package:trader_jorney/core/services/auth_services.dart';
import 'package:trader_jorney/features/widgets/auth_input_field.dart';
import 'package:trader_jorney/features/widgets/signup/signup_header.dart';
import 'package:trader_jorney/features/widgets/signup/error_banner.dart';
import 'package:trader_jorney/features/widgets/forms/country_dropdown.dart';
import 'package:trader_jorney/features/widgets/signup/success_dialog.dart';
import 'package:trader_jorney/features/widgets/footer_text.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  // Controllers
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final AuthService _authService = AuthService();

  // States
  bool _isLoading = false;
  String _selectedCountry = 'France';
  List<String> _errors = [];

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateAndSignUp() {
    setState(() {
      _errors = [];
    });

    // Validation du formulaire
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Validation supplémentaire
    if (_firstNameController.text.trim().isEmpty) {
      setState(() => _errors.add('Le nom est requis'));
    }
    
    if (_lastNameController.text.trim().isEmpty) {
      setState(() => _errors.add('Le prénom est requis'));
    }
    
    if (_passwordController.text != _confirmPasswordController.text) {
      setState(() => _errors.add('Les mots de passe ne correspondent pas'));
    }

    if (_errors.isEmpty) {
      _performSignUp();
    }
  }

  Future<void> _performSignUp() async {
    setState(() => _isLoading = true);
    
    try {
      // Créer le compte avec Firebase
      final userCredential = await _authService.signUpWithCredentials(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
      );

      if (!mounted) return;

      if (userCredential.user != null) {
        setState(() => _isLoading = false);
        
        // Afficher le dialogue de succès
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => SuccessDialog(
            userName: _firstNameController.text.trim(),
            onConfirm: () {
              Navigator.of(context).pop();
              AppRouter.goToHome(context);
            },
          ),
        );
      }
    } catch (e) {
      print("Erreur d'inscription: $e");
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errors = [e.toString().replaceAll('Exception: ', '')];
        });
      }
    }
  }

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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                SignUpHeader(
                  onSignInTap: () => AppRouter.goToAuth(context),
                ),

                SizedBox(height: AppTheme.spacing16),
                
                // Bannière d'erreurs
                ErrorBanner(errors: _errors),
                if (_errors.isNotEmpty) SizedBox(height: AppTheme.spacing24),
                
                // Nom et Prénom
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: AppTheme.spacing8),
                          AuthInputField(
                            controller: _firstNameController,
                            hintText: 'John',
                            label: 'Nom',
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Requis';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: AppTheme.spacing16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: AppTheme.spacing8),
                          AuthInputField(
                            controller: _lastNameController,
                            hintText: 'Doe',
                            label: 'Prénom',
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Requis';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: AppTheme.spacing24),
                
                // Email
                SizedBox(height: AppTheme.spacing8),
                AuthInputField(
                  controller: _emailController,
                  hintText: 'example@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                  label: 'Email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email requis';
                    }
                    if (!value.contains('@')) {
                      return 'Email invalide';
                    }
                    return null;
                  },
                ),
                
                SizedBox(height: AppTheme.spacing24),
                
                // Pays
                Text('Pays', style: AppTheme.bodyMediumStyle),
                SizedBox(height: AppTheme.spacing8),
                CountryDropdown(
                  value: _selectedCountry,
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedCountry = newValue!;
                    });
                  },
                ),
                
                SizedBox(height: AppTheme.spacing24),
                
                // Mot de passe
                SizedBox(height: AppTheme.spacing8),
                AuthInputField(
                  controller: _passwordController,
                  hintText: 'Entrer le mot de passe',
                  label: 'Mot de passe',
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Mot de passe requis';
                    }
                    if (value.length < 6) {
                      return 'Au moins 6 caractères';
                    }
                    return null;
                  },
                ),
                
                SizedBox(height: AppTheme.spacing24),
                
                // Confirmer mot de passe
                SizedBox(height: AppTheme.spacing8),
                AuthInputField(
                  controller: _confirmPasswordController,
                  hintText: 'Confirmer le mot de passe',
                  isPassword: true,
                  label: 'Confirmer le mot de passe',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirmation requise';
                    }
                    return null;
                  },
                ),
                
                SizedBox(height: AppTheme.spacing32),
                
                // Bouton S'inscrire
                SizedBox(
                  width: double.infinity,
                  height: 56.h,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _validateAndSignUp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                      ),
                      elevation: 0,
                    ),
                    child: _isLoading
                        ? SizedBox(
                            width: 24.w,
                            height: 24.w,
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text('S\'inscrire', style: AppTheme.buttonStyle),
                  ),
                ),
                
                SizedBox(height: AppTheme.spacing24),
                
                // Conditions de service
                const FooterText(),
                
                SizedBox(height: AppTheme.spacing24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}