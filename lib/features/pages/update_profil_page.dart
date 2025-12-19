import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
// Import du widget réutilisable
import 'package:trader_jorney/features/widgets/auth_input_field.dart';
import 'package:trader_jorney/features/widgets/forms/country_dropdown.dart';
import 'package:trader_jorney/core/services/user_services.dart';
import 'package:trader_jorney/core/services/auth_services.dart';

class UpdateProfilPage extends StatefulWidget {
  const UpdateProfilPage({super.key});

  @override
  State<UpdateProfilPage> createState() => _UpdateProfilPageState();
}

class _UpdateProfilPageState extends State<UpdateProfilPage> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  
  String _selectedCountry = 'France';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    setState(() => _isLoading = true);
    try {
      final userProfile = await _userService.getUserProfile();
      final currentUser = _authService.currentUser;

      if (userProfile != null) {
        _firstNameController.text = userProfile['firstName'] ?? '';
        _lastNameController.text = userProfile['lastName'] ?? '';
        _selectedCountry = userProfile['country'] ?? 'France';
      } else if (currentUser != null) {
        // Fallback to Auth displayName if Firestore profile missing
        final names = currentUser.displayName?.split(' ') ?? [];
        if (names.isNotEmpty) _firstNameController.text = names.first;
        if (names.length > 1) _lastNameController.text = names.sublist(1).join(' ');
      }
      
      if (currentUser != null) {
        _emailController.text = currentUser.email ?? '';
      }
    } catch (e) {
      print("Error loading profile: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // Fonction pour afficher un message en haut (Overlay) — n'effectue plus de pop de la page.
  void _showSuccessAndPop() {
    // Retirer les SnackBar précédentes pour éviter l'empilement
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
                    'Profil mis à jour avec succès',
                    style: AppTheme.bodyMediumStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // fermer le pop (overlay) sans fermer la page
                    overlayEntry.remove();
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

    // Durée d'affichage -> suppression de l'overlay uniquement (ne ferme pas la page)
    Future.delayed(const Duration(seconds: 3), () {
      if (overlayEntry.mounted) overlayEntry.remove();
    });
  }

  Future<void> _validateAndUpdateProfil() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        await _userService.updateProfile(
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          country: _selectedCountry,
        );
        
        if (mounted) {
          _showSuccessAndPop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur: ${e.toString().replaceAll('Exception: ', '')}'),
              backgroundColor: AppTheme.errorColor,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        // L'AppBar est stylisée via AppBarTheme dans AppTheme.dart,
        backgroundColor: AppTheme.backgroundColor, 
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.textPrimaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Modifier mon profil',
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
              SizedBox(height: AppTheme.spacing24),

              // Champ Nom
              AuthInputField(
                controller: _firstNameController,
                hintText: 'John',
                label: 'Nom',
              ),

              SizedBox(height: AppTheme.spacing16),

              // Champ Prénom
              AuthInputField(
                controller: _lastNameController,
                hintText: 'Doe',
                label: 'Prénom',
              ),

              SizedBox(height: AppTheme.spacing16),

              // Champ Email (Read-only typically for Firebase Auth unless re-auth flow)
              AuthInputField(
                controller: _emailController,
                hintText: 'example@gmail.com',
                keyboardType: TextInputType.emailAddress,
                label: 'Email',
                // Optional: make it read-only or handle email change separately
                // readOnly: true, 
              ),

              SizedBox(height: AppTheme.spacing32),

              
              
              Text('Pays', style: AppTheme.bodyMediumStyle),
              _buildCountryDropdown(), 
              
              SizedBox(height: AppTheme.spacing32),

              // Bouton Enregistrer (Mettre à jour)
              _buildUpdateButton(),

            ],
          ),
        ),
        
      ),
      
    );
    
  }

  
  
  // Widget pour le champ Pays (simulé par un DropdownButtonFormField)
  Widget _buildCountryDropdown() {
    return CountryDropdown(
      value: _selectedCountry,
      onChanged: (String? newValue) {
        setState(() {
          _selectedCountry = newValue!;
        });
      },
    );
  }

  // Widget pour le bouton de mise à jour/enregistrement
  Widget _buildUpdateButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _validateAndUpdateProfil,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: AppTheme.spacing16),
        backgroundColor: AppTheme.primaryColor,
        // Les autres styles viennent de l'ElevatedButtonThemeData dans AppTheme.dart
      ),
      child: _isLoading
          ? SizedBox(
              height: AppTheme.iconMedium,
              width: AppTheme.iconMedium,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : Text(
              'Enregistrer',
              style: AppTheme.buttonStyle,
            ),
    );
  }
}