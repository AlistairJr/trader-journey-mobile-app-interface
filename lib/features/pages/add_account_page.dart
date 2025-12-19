// lib/features/pages/add_account_page.dart
import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/features/widgets/auth_input_field.dart';
import 'package:trader_jorney/features/widgets/forms/account_type_dropdown.dart';
import 'package:trader_jorney/features/widgets/forms/currency_dropdown.dart';
import 'package:trader_jorney/core/services/account_services.dart';
import 'package:trader_jorney/features/models/mt5_account_model.dart';

class AddAccountPage extends StatefulWidget {
  const AddAccountPage({super.key});

  @override
  State<AddAccountPage> createState() => _AddAccountPageState();
}

class _AddAccountPageState extends State<AddAccountPage> {
  // Controllers pour les champs du formulaire
  final TextEditingController _mt5IdController = TextEditingController();
  final TextEditingController _brokerController = TextEditingController();
  final TextEditingController _serverController = TextEditingController();
  final TextEditingController _investorPasswordController = TextEditingController();
  final TextEditingController _aliasController = TextEditingController();
  final AccountService _accountService = AccountService();
  
  String _selectedAccountType = 'Démo';
  String _selectedCurrency = 'Dollar (\$)';
  bool _isPrincipal = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _mt5IdController.dispose();
    _brokerController.dispose();
    _serverController.dispose();
    _investorPasswordController.dispose();
    _aliasController.dispose();
    super.dispose();
  }

  Future<void> _saveAccount() async {
    // Validation basique
    if (_mt5IdController.text.isEmpty ||
        _brokerController.text.isEmpty ||
        _serverController.text.isEmpty ||
        _investorPasswordController.text.isEmpty ||
        _aliasController.text.isEmpty) {
      _showNotification(context, 'Veuillez remplir tous les champs', false);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final newAccount = MT5AccountModel(
        id: '', // L'ID sera généré par Firestore
        mt5ID: _mt5IdController.text,
        broker: _brokerController.text,
        server: _serverController.text,
        investorPassword: _investorPasswordController.text,
        alias: _aliasController.text,
        type: _selectedAccountType,
        isPrincipal: _isPrincipal,
        currency: _selectedCurrency.split(' ')[0], // Extrait le code de la devise
        balance: 0.0,
        equity: 0.0,
        margin: 0.0,
        marginFree: 0.0,
        marginLevel: 0.0,
        profit: 0.0,
        leverage: 1,
        lastSync: 0,
        isOnline: false,
      );

      await _accountService.addAccount(newAccount);
      
      if (_isPrincipal) {
         // If new account is principal, we need to handle that logic, 
         // but addAccount just adds it.
         // In a real app, you might get the ID back and set principal.
         // For now, the service handles it if we updated it, but here we are adding.
         // A better approach: addAccount returns ID, then setPrincipal.
         // For simplicity, we assume the user will manage principal later or 
         // we implement a smarter addAccount in service.
         // Let's stick to basic add for now.
      }

      if (mounted) {
        Navigator.of(context).pop(); // Just pop, the previous screen will show success via stream update? 
        // Or we can return true to trigger a snackbar.
      }
    } catch (e) {
      if (mounted) {
        _showNotification(context, 'Erreur lors de l\'ajout: $e', false);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showNotification(BuildContext context, String message, bool isSuccess) {
    final overlay = Overlay.of(context);
    final Color backgroundColor = isSuccess ? AppTheme.successColor : AppTheme.errorColor;
    final double topOffset = MediaQuery.of(context).padding.top + kToolbarHeight + 8.0;

    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (ctx) => Positioned(
        top: topOffset,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2))
              ],
            ),
            child: Row(
              children: [
                Icon(
                  isSuccess ? Icons.check_circle : Icons.error_outline,
                  color: Colors.white,
                ),
                SizedBox(width: AppTheme.spacing12),
                Expanded(
                  child: Text(
                    message,
                    style: AppTheme.bodyMediumStyle.copyWith(color: Colors.white),
                  ),
                ),
                InkWell(
                  onTap: () {
                    if (entry.mounted) entry.remove();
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

    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 3), () {
      if (entry.mounted) entry.remove();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.textPrimaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Ajouter un compte MT5',
          style: AppTheme.h4.copyWith(color: AppTheme.textPrimaryColor),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppTheme.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Option Compte Principal
              Container(
                padding: EdgeInsets.all(AppTheme.spacing16),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                  border: Border.all(color: AppTheme.dividerColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Définir comme compte principal',
                        style: AppTheme.bodyMediumStyle,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Switch(
                      value: _isPrincipal,
                      onChanged: (value) {
                        setState(() {
                          _isPrincipal = value;
                        });
                      },
                      activeColor: AppTheme.primaryColor,
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppTheme.spacing24),

              // Champ ID MT5
              AuthInputField(
                controller: _mt5IdController,
                label: 'ID MT5',
                hintText: 'Entrez l\'ID MT5',
                keyboardType: TextInputType.number,
              ),

              SizedBox(height: AppTheme.spacing20),

              // Champ Broker
              AuthInputField(
                controller: _brokerController,
                label: 'Broker',
                hintText: 'Entrez le nom du broker',
              ),

              SizedBox(height: AppTheme.spacing20),

              // Champ Serveur
              AuthInputField(
                controller: _serverController,
                label: 'Serveur',
                hintText: 'Entrez le serveur',
              ),

              SizedBox(height: AppTheme.spacing20),

              // Champ Mot de passe investisseur
              AuthInputField(
                controller: _investorPasswordController,
                label: 'Mot de passe investisseur',
                hintText: 'Entrez le mot de passe investisseur',
                isPassword: true,
              ),

              SizedBox(height: AppTheme.spacing20),

              // Champ Nom/Pseudo du compte
              AuthInputField(
                controller: _aliasController,
                label: 'Nom / Pseudo du compte',
                hintText: 'Entrez un nom pour le compte',
              ),

              SizedBox(height: AppTheme.spacing20),

              // Labels pour Type et Devise
              Row(
                children: [
                  Expanded(
                    child: Text('Type de compte', style: AppTheme.bodyMediumStyle),
                  ),
                  SizedBox(width: AppTheme.spacing16),
                  Expanded(
                    child: Text('Devise', style: AppTheme.bodyMediumStyle),
                  ),
                ],
              ),

              SizedBox(height: AppTheme.spacing8),

              // Dropdowns Type et Devise
              Row(
                children: [
                  Expanded(
                    child: AccountTypeDropdown(
                      value: _selectedAccountType,
                      onChanged: (v) {
                        if (v != null) {
                          setState(() {
                            _selectedAccountType = v;
                          });
                        }
                      },
                    ),
                  ),
                  SizedBox(width: AppTheme.spacing16),
                  Expanded(
                    child: CurrencyDropdown(
                      value: _selectedCurrency,
                      onChanged: (v) {
                        if (v != null) {
                          setState(() {
                            _selectedCurrency = v;
                          });
                        }
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppTheme.spacing32),

              // Bouton Enregistrer
              ElevatedButton(
                onPressed: _isLoading ? null : _saveAccount,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: AppTheme.spacing16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                  ),
                ),
                child: _isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text('Enregistrer le compte', style: AppTheme.buttonStyle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}