// lib/features/pages/change_password_page.dart
import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/features/widgets/auth_input_field.dart';
// Supposons que ces widgets sont créés ou existent
import 'package:trader_jorney/features/widgets/dialogs/confirmation_dialog.dart';
import 'package:trader_jorney/core/services/auth_services.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final AuthService _authService = AuthService();

  bool _isLoading = false;

  //================================================================//
  // Methods
  //================================================================//

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Affiche la boîte de dialogue de confirmation
  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (ctx) => ConfirmationDialog(
        title: 'Changer le mot de passe',
         message: 'En continuant, vous serez rediriger vers la page de connexion pour valider le nouveau mot de passe',
        confirmText: 'Confirmer',
        cancelText: 'Annuler',
        icon: Icons.notifications_active_outlined, // Icône de notification pour coller à l'image
        iconColor: AppTheme.infoColor,
        onConfirm: () {
          Navigator.of(ctx).pop(); // Fermer la modale
          _updatePassword(); // Procéder à la mise à jour
        },
        onCancel: () {
          Navigator.of(ctx).pop(); // Fermer la modale
        },
      ),
    );
  }

  // Gère la validation du formulaire et l'affichage de la modale
  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      _showConfirmationDialog();
    }
  }

  // Affiche une notification en haut (Overlay) avec icône check et croix pour fermer — ne ferme pas la page.
  void _showSuccessOverlay(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final overlay = Overlay.of(context);

    final double topOffset = MediaQuery.of(context).padding.top + kToolbarHeight + 8.0;

    late OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: topOffset,
        left: 16.0,
        right: 16.0,
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.successColor,
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Text(
                    message,
                    style: AppTheme.bodyMediumStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    if (overlayEntry.mounted) overlayEntry.remove();
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Icon(Icons.close, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 3), () {
      if (overlayEntry.mounted) overlayEntry.remove();
    });
  }

  // Update user password
  Future<void> _updatePassword() async {
    if (_formKey.currentState!.validate()){
      setState(() => _isLoading = true);

      try {
        await _authService.changePassword(_oldPasswordController.text, _newPasswordController.text);
        _showSuccessOverlay("Votre mot de passe a été mise à jour.");
      } catch (e) {
        // Gérez l'erreur ici, affichez un message d'erreur
        print("Erreur lors du changement de mot de passe: $e");
      } finally {
        // Assurez-vous que _isLoading est toujours réglé sur false dans le bloc finally
        setState(() => _isLoading = false);
      }
    }
  }

  //================================================================//
  // Widget
  //================================================================//

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor, // Surcharger du thème
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.textPrimaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Changer le mot de passe',
          style: AppTheme.h4.copyWith(color: AppTheme.textPrimaryColor),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppTheme.spacing16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Description
              Padding(
                padding: EdgeInsets.only(bottom: AppTheme.spacing24),
                child: Text(
                  'Pour garantir la sécurité de votre compte, veuillez choisir un mot de passe sécurisé. Utilisez une combinaison de lettres, chiffres et caractères spéciaux.',
                  style: AppTheme.bodyMediumSecondary,
                ),
              ),

              // Ancien mot de passe
              AuthInputField(
                controller: _oldPasswordController,
                label: 'Ancien mot de passe',
                hintText: 'Veuillez entrer votre ancien mot de passe',
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'L\'ancien mot de passe est requis';
                  }
                  return null;
                },
              ),

              SizedBox(height: AppTheme.spacing16),

              // Nouveau mot de passe
              AuthInputField(
                controller: _newPasswordController,
                label: 'Nouveau mot de passe',
                hintText: 'Veuillez entrer votre nouveau mot de passe',
                isPassword: true,
                validator: (value) {
                  if (value == null || value.length < 8) {
                    return 'Le mot de passe doit contenir au moins 8 caractères';
                  }
                  return null;
                },
              ),

              SizedBox(height: AppTheme.spacing16),

              // Confirmer le mot de passe
              AuthInputField(
                controller: _confirmPasswordController,
                label: 'Confirmer le mot de passe',
                hintText: 'Veuillez entrer votre nouveau mot de passe',
                isPassword: true,
                validator: (value) {
                  if (value != _newPasswordController.text) {
                    return 'Les mots de passe ne correspondent pas';
                  }
                  return null;
                },
              ),

              SizedBox(height: AppTheme.spacing32),

              // Bouton Mettre à jour
              ElevatedButton(
                onPressed: _isLoading ? null : _onSubmit,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: AppTheme.spacing16),
                  backgroundColor: AppTheme.primaryColor,
                ),
                child: _isLoading
                    ? SizedBox(
                        height: AppTheme.iconMedium,
                        width: AppTheme.iconMedium,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        'Mettre à jour',
                        style: AppTheme.buttonStyle,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
