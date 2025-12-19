// lib/features/pages/account_detail_page.dart
import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/features/widgets/account/account_detail_header.dart';
import 'package:trader_jorney/features/widgets/auth_input_field.dart';
import 'package:trader_jorney/features/widgets/forms/account_type_dropdown.dart';
import 'package:trader_jorney/features/widgets/forms/currency_dropdown.dart';
import 'package:trader_jorney/core/services/account_services.dart';
import 'package:trader_jorney/features/models/mt5_account_model.dart';

class AccountDetailPage extends StatefulWidget {
  final Map<String, dynamic> accountData;

  const AccountDetailPage({super.key, required this.accountData});

  @override
  State<AccountDetailPage> createState() => _AccountDetailPageState();
}

class _AccountDetailPageState extends State<AccountDetailPage> {
  late final TextEditingController _mt5IdController;
  late final TextEditingController _serverController;
  late final TextEditingController _aliasController;
  late final TextEditingController _brokerController;
  late final TextEditingController _investorPasswordController;
  
  late bool _isPrincipal;
  late String _selectedAccountType;
  late String _selectedCurrency;
  late bool _isOnline;
  
  final AccountService _accountService = AccountService();
  bool _isLoading = false;
  late MT5AccountModel _accountModel;

  @override
  void initState() {
    super.initState();
    
    // Initialize from map, ensuring ID exists
    _accountModel = MT5AccountModel.fromMap(
        widget.accountData, 
        widget.accountData['id'] ?? ''
    );

    _mt5IdController = TextEditingController(text: _accountModel.mt5ID);
    _serverController = TextEditingController(text: _accountModel.server);
    _aliasController = TextEditingController(text: _accountModel.alias);
    _brokerController = TextEditingController(text: _accountModel.broker);
    _investorPasswordController = TextEditingController(text: _accountModel.investorPassword);
    
    _isPrincipal = _accountModel.isPrincipal;
    _selectedAccountType = _accountModel.type;
    _selectedCurrency = _mapCurrencyCodeToValue(_accountModel.currency);
    _isOnline = _accountModel.isOnline;
  }

  @override
  void dispose() {
    _mt5IdController.dispose();
    _serverController.dispose();
    _aliasController.dispose();
    _brokerController.dispose();
    _investorPasswordController.dispose();
    super.dispose();
  }

  String _mapCurrencyCodeToValue(String code) {
    // Cette fonction doit correspondre aux valeurs du CurrencyDropdown
    if (code == 'EUR') return 'Euro (€)';
    // La valeur par défaut est Dollar
    return 'Dollar (\$)';
  }

  Future<void> _saveChanges() async {
    setState(() => _isLoading = true);
    
    try {
      final updatedAccount = _accountModel.copyWith(
        mt5ID: _mt5IdController.text,
        server: _serverController.text,
        alias: _aliasController.text,
        type: _selectedAccountType,
        broker: _brokerController.text,
        currency: _selectedCurrency.split(' ')[0], // Sauvegarde "USD" ou "EUR"
        investorPassword: _investorPasswordController.text,
        isPrincipal: _isPrincipal,
        // Keep other fields
      );
      
      await _accountService.updateAccount(updatedAccount);
      
      if (_isPrincipal && !_accountModel.isPrincipal) {
          // If it became principal, call the service to update others
          // The current updateAccount does just update this doc.
          // We should call setPrincipalAccount ideally, but that toggles
          // based on ID. 
          await _accountService.setPrincipalAccount(updatedAccount.id);
      }

      if (mounted) {
        _showNotification(context, 'Modifications enregistrées avec succès', true);
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        _showNotification(context, 'Erreur lors de la mise à jour: $e', false);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _deleteAccount() async {
     try {
       await _accountService.deleteAccount(_accountModel.id);
       if (mounted) {
         Navigator.of(context).pop(); // Dialog
         Navigator.of(context).pop(); // Screen
       }
     } catch (e) {
       if (mounted) {
         Navigator.of(context).pop(); // Dialog
         _showNotification(context, 'Erreur lors de la suppression: $e', false);
       }
     }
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
          _accountModel.alias,
          style: AppTheme.h4.copyWith(color: AppTheme.textPrimaryColor),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppTheme.spacing16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Badge Principal avec indicateur en ligne
                  Row(
                    children: [
                      if (_isPrincipal)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.successColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Principal',
                            style: AppTheme.bodySmallStyle.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      if (_isPrincipal) SizedBox(width: AppTheme.spacing8),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: _isOnline 
                              ? AppTheme.successColor 
                              : AppTheme.textSecondaryColor.withOpacity(0.3),
                          shape: BoxShape.circle,
                          boxShadow: _isOnline
                              ? [
                                  BoxShadow(
                                    color: AppTheme.successColor.withOpacity(0.5),
                                    blurRadius: 4,
                                    spreadRadius: 1,
                                  )
                                ]
                              : null,
                        ),
                      ),
                      SizedBox(width: AppTheme.spacing8),
                      Text(
                        _isOnline ? 'En ligne' : 'Hors ligne',
                        style: AppTheme.bodySmallStyle.copyWith(
                          color: _isOnline
                              ? AppTheme.successColor
                              : AppTheme.textSecondaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppTheme.spacing12),

                  AccountDetailHeader(
                    accountHolderName: widget.accountData['holder'] as String? ?? 'Utilisateur', // Provide default or fetch
                    accountNumber: _accountModel.mt5ID,
                    lastUpdate: _accountModel.lastUpdateFormatted,
                    totalCapital: _accountModel.balanceFormatted,
                    isPrincipal: _isPrincipal,
                  ),

                  SizedBox(height: AppTheme.spacing24),

                  // Toggle Compte Principal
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
                            // Logic handled in save
                          },
                          activeColor: AppTheme.primaryColor,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppTheme.spacing24),

                  AuthInputField(
                    controller: _mt5IdController,
                    label: 'ID MT5',
                    hintText: _mt5IdController.text,
                  ),

                  SizedBox(height: AppTheme.spacing20),

                  AuthInputField(
                    controller: _brokerController,
                    label: 'Broker',
                    hintText: 'Entrez le nom du broker',
                  ),

                  SizedBox(height: AppTheme.spacing20),

                  AuthInputField(
                    controller: _serverController,
                    label: 'Serveur',
                    hintText: _serverController.text,
                  ),

                  SizedBox(height: AppTheme.spacing20),

                  // Label pour le mot de passe investisseur avec infobulle
                  Row(
                    children: [
                      Text('Mot de passe investisseur', style: AppTheme.bodyMediumStyle),
                      SizedBox(width: AppTheme.spacing8),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              backgroundColor: AppTheme.surfaceColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                              ),
                              title: Text('Mot de passe investisseur', style: AppTheme.h5),
                              content: Text(
                                "C'est le mot de passe qui permet de se connecter à votre compte sur votre broker avec des droits de lecture seule.",
                                style: AppTheme.bodyMediumSecondary,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: Text('OK', style: AppTheme.buttonStyle.copyWith(color: AppTheme.primaryColor)),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Icon(
                          Icons.info_outline,
                          size: 16,
                          color: AppTheme.textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppTheme.spacing8),
                  AuthInputField(
                    controller: _investorPasswordController,
                    label: '', // Ajout d'un label vide pour satisfaire le paramètre requis
                    hintText: 'Entrez le mot de passe investisseur',
                    isPassword: true,
                  ),

                  SizedBox(height: AppTheme.spacing20),

                  AuthInputField(
                    controller: _aliasController,
                    label: 'Nom / Pseudo du compte',
                    hintText: _aliasController.text,
                  ),

                  SizedBox(height: AppTheme.spacing20),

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

                  Row(
                    children: [
                      Expanded(
                        child: AccountTypeDropdown(
                          value: _selectedAccountType,
                          onChanged: (v) {
                            if (v != null) setState(() => _selectedAccountType = v);
                          },
                        ),
                      ),
                      SizedBox(width: AppTheme.spacing16),
                      Expanded(
                        child: CurrencyDropdown(
                          value: _selectedCurrency,
                          onChanged: (v) {
                            if (v != null) setState(() => _selectedCurrency = v);
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppTheme.spacing32),
                ],
              ),
            ),
          ),

          // Barre de boutons en bas
          Container(
            padding: EdgeInsets.all(AppTheme.spacing16),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  // Bouton Supprimer à gauche
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _showDeleteConfirmationDialog(context);
                      },
                      icon: Icon(Icons.delete_outline, size: 20),
                      label: Text('Supprimer'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.errorColor,
                        side: BorderSide(color: AppTheme.errorColor),
                        padding: EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: AppTheme.spacing16),

                  // Bouton Enregistrer à droite
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _saveChanges,
                      icon: _isLoading 
                        ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) 
                        : Icon(Icons.check, size: 20),
                      label: Text('Enregistrer'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showNotification(BuildContext context, String message, bool isSuccess) {
    final overlay = Overlay.of(context);
    final Color backgroundColor = isSuccess ? AppTheme.successColor : AppTheme.infoColor;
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
              boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2))],
            ),
            child: Row(
              children: [
                Icon(isSuccess ? Icons.check_circle : Icons.info_outline, color: Colors.white),
                SizedBox(width: AppTheme.spacing12),
                Expanded(
                  child: Text(message, style: AppTheme.bodyMediumStyle.copyWith(color: Colors.white)),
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

  void _showDeleteConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.surfaceColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppTheme.errorColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.error_outline,
                    color: AppTheme.errorColor,
                    size: 40,
                  ),
                ),
              ),
              SizedBox(height: AppTheme.spacing16),
              Text(
                'Supprimer ce compte',
                style: AppTheme.h5.copyWith(color: AppTheme.textPrimaryColor),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppTheme.spacing8),
              Text(
                'En continuant, toutes les données et paramètres de ce compte seront supprimés. Cette action est irréversible.',
                style: AppTheme.bodyMediumSecondary,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppTheme.spacing24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.textSecondaryColor,
                        side: BorderSide(color: AppTheme.dividerColor),
                        padding: EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                        ),
                      ),
                      child: Text('Annuler', style: AppTheme.buttonStyle.copyWith(color: AppTheme.textSecondaryColor)),
                    ),
                  ),
                  SizedBox(width: AppTheme.spacing16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _deleteAccount();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.errorColor,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: AppTheme.spacing12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                        ),
                      ),
                      child: Text('Confirmer', style: AppTheme.buttonStyle),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}