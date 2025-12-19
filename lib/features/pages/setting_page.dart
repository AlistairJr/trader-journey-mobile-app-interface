import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/core/routing/app_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Widgets réutilisables
import 'package:trader_jorney/features/widgets/settings/language_picker_dialog.dart';
import 'package:trader_jorney/features/widgets/settings/settings_card.dart';
import 'package:trader_jorney/features/widgets/settings/setting_option_tile.dart';
import 'package:trader_jorney/features/widgets/settings/reusable_switch_tile.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  bool _darkMode = true;
  String _language = 'Francais';
  
  get onTap => null;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _darkMode = prefs.getBool('darkMode') ?? true;
      _language = prefs.getString('language') ?? 'Francais';
    });
  }

  Future<void> _setDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value);
    setState(() => _darkMode = value);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Préférence enregistrée. Redémarrer l\'app pour appliquer.')),
    );
  }

  Future<void> _setLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', lang);
    setState(() => _language = lang);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Langue définie sur $lang')),
    );
  }

  Future<void> _openLanguagePicker() async {
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => LanguagePickerDialog(initial: _language),
    );

    if (result != null && result.isNotEmpty) {
      await _setLanguage(result);
    }
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surfaceColor,
        title: Text('Se déconnecter', style: TextStyle(color: AppTheme.textPrimaryColor)),
        content: Text('Voulez-vous vraiment vous déconnecter ?', style: TextStyle(color: AppTheme.textSecondaryColor)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Annuler', style: TextStyle(color: AppTheme.textPrimaryColor)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('Déconnexion', style: TextStyle(color: AppTheme.errorColor)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      // Aller à la page d'authentification en remplaçant l'historique
      AppRouter.goToAuth(context);
    }
  }

  Future<void> _deleteAccount() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surfaceColor,
        title: Text('Supprimer mon compte', style: TextStyle(color: AppTheme.textPrimaryColor)),
        content: Text('Êtes-vous sûr de vouloir supprimer votre compte ? Cette action est irréversible.', style: TextStyle(color: AppTheme.textSecondaryColor)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Annuler', style: TextStyle(color: AppTheme.textPrimaryColor)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('Supprimer', style: TextStyle(color: AppTheme.errorColor)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      // Logique de suppression de compte (API call, etc.)
      // Après suppression, on peut déconnecter l'utilisateur.
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Compte supprimé avec succès.')),
      );
      AppRouter.goToAuth(context);
    }
  }
  
  // Simule l'ouverture d'un lien (nécessite un package comme url_launcher pour une vraie app)
  Future<void> _openPrivacyPolicy() async {
    const url = 'https://www.votre-site-web.com/politique-confidentialite';
    // Dans une vraie application, utiliser url_launcher:
    // if (await canLaunchUrl(Uri.parse(url))) {
    //   await launchUrl(Uri.parse(url));
    // } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ouverture de la politique de confidentialité: $url')),
      );
    // }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Paramètres', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppTheme.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Compte
            Padding(
              padding: EdgeInsets.only(
                left: AppTheme.spacing4,
                bottom: AppTheme.spacing12,
              ),
              child: Text(
                'Compte',
                style: AppTheme.bodySmallSecondary.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            
            SettingsCard(
              children: [
                SettingOptionTile(
                  leading: Icons.person_outline,
                  title: 'Modifier mon Profil',
                  trailing: const Icon(Icons.chevron_right, color: AppTheme.textSecondaryColor),
                  onTap: () {
                    AppRouter.gotToUpadateProfil(context);
                  },
                ),
                const Divider(height: 1, color: AppTheme.dividerColor),
                SettingOptionTile(
                  leading: Icons.lock_outline,
                  title: 'Changer de mot de passe',
                  trailing: const Icon(Icons.chevron_right, color: AppTheme.textSecondaryColor),
                    onTap: () {
                    AppRouter.goToChangePassword(context);
                  },
                ),
                const Divider(height: 1, color: AppTheme.dividerColor),
                SettingOptionTile(
                  leading: Icons.account_balance,
                  title: 'Mes compte MT5',
                  trailing: const Icon(Icons.chevron_right, color: AppTheme.textSecondaryColor),
                  onTap: () {
                    AppRouter.goToMyAccount(context);
                  },
                ),
              ],
            ),

            SizedBox(height: AppTheme.spacing24),

            // Section Autre
            Padding(
              padding: EdgeInsets.only(
                left: AppTheme.spacing4,
                bottom: AppTheme.spacing12,
              ),
              child: Text(
                'Autre',
                style: AppTheme.bodySmallSecondary.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            
            SettingsCard(
              children: [
                SettingOptionTile(
                  leading: Icons.language,
                  title: 'Langue',
                  subtitle: _language,
                  trailing: const Icon(Icons.chevron_right, color: AppTheme.textSecondaryColor),
                  onTap: _openLanguagePicker,
                ),
                /*const Divider(height: 1, color: AppTheme.dividerColor),
                ReusableSwitchTile(
                  leading: Icons.dark_mode,
                  title: 'Mode sombre',
                  subtitle: 'Activer/desactiver le mode sombre',
                  value: _darkMode,
                  onChanged: _setDarkMode,
                ),*/
              ],
            ),

            SizedBox(height: AppTheme.spacing24),
            
            // Section Sécurité et Confidentialité
            Padding(
              padding: EdgeInsets.only(
                left: AppTheme.spacing4,
                bottom: AppTheme.spacing12,
              ),
              child: Text(
                'Sécurité et Confidentialité',
                style: AppTheme.bodySmallSecondary.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            
            SettingsCard(
              children: [
                SettingOptionTile(
                  leading: Icons.policy_outlined,
                  title: 'Politiques de confidentialité',
                  trailing: const Icon(Icons.open_in_new, color: AppTheme.textSecondaryColor),
                  onTap: _openPrivacyPolicy, // Fonction pour ouvrir la page web
                ),
              ],
            ),

            SizedBox(height: AppTheme.spacing24),

            // Bouton Déconnexion
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _logout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.errorColor,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Se déconnecter',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: AppTheme.spacing16),
            
            // Bouton Supprimer mon compte
            Container(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _deleteAccount,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.errorColor,
                  side: const BorderSide(color: AppTheme.errorColor, width: 1.5),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  'Supprimer mon compte',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            SizedBox(height: AppTheme.spacing32),
          ],
        ),
      ),
    );
  }
}