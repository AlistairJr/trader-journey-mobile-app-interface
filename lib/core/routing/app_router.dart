import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Import de vos pages
import 'package:trader_jorney/features/pages/onboarding_page.dart';
import 'package:trader_jorney/features/pages/login_page.dart';
import 'package:trader_jorney/features/pages/forgot_password_page.dart';
import 'package:trader_jorney/features/pages/signup_page.dart';
import 'package:trader_jorney/features/pages/home_page.dart';
import 'package:trader_jorney/features/pages/setting_page.dart';
import 'package:trader_jorney/features/pages/notification_page.dart';
import 'package:trader_jorney/features/pages/update_profil_page.dart';
import 'package:trader_jorney/features/pages/change_password_page.dart';
import 'package:trader_jorney/features/pages/my_account_page.dart';
import 'package:trader_jorney/features/pages/account_detail_page.dart';
import 'package:trader_jorney/features/pages/bilan_page.dart';
import 'package:trader_jorney/features/pages/history_page.dart';
import 'package:trader_jorney/features/pages/objectifs_page.dart';
import 'package:trader_jorney/features/pages/Calendrier_page.dart';
import 'package:trader_jorney/features/pages/Progression_page.dart';



class AppRouter {
  // Instance singleton
  static final AppRouter _instance = AppRouter._internal();
  factory AppRouter() => _instance;
  AppRouter._internal();

  // Configuration du router
  late final GoRouter router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    redirect: _handleRedirect,
    routes: [
      // Route de démarrage (Onboarding)
      GoRoute(
        path: '/',
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),

      // Route d'authentification
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const LoginPage(),
      ),

      // Route mot de passe oublié
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),

      // Route d'inscription
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const SignUpPage(),
      ),

      // Route de la page d'accueil (tableau de bord)
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),

      // --- AUTRES PAGES DE L'APPLICATION ---
      GoRoute(
        path: '/bilan',
        name: 'bilan',
        builder: (context, state) => const BilanPage(),
      ),
      GoRoute(
        path: '/historique',
        name: 'historique',
        builder: (context, state) => const HistoryPage(),
      ),
      GoRoute(
        path: '/progression',
        name: 'progression',
        builder: (context, state) => const ProgressionPage(),
      ),
      GoRoute(
        path: '/calendrier',
        name: 'calendrier',
        builder: (context, state) => const CalendrierPage(),
      ),
      GoRoute(
        path: '/objectif',
        name: 'objectif',
        builder: (context, state) => const ObjectifsPage(),
      ),

      // Route des paramètres
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingPage(),
      ),

      // Route des notifications
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationPage(),
      ),

      //Route de modification profil
      GoRoute(
        path: '/updateprofil',
        name: 'updateprofil',
        builder: (context, state) => const UpdateProfilPage(),
      ),

      //Route de changement de mot de passe
      GoRoute(
        path: '/changepassword',
        name: 'changepassword',
        builder: (context, state) => const ChangePasswordPage(),
      ),

      //Route de gestion de compte
      GoRoute(
        path: '/myaccount',
        name: 'myaccount',
        builder: (context, state) => const MyAccountPage(),
        ),
      
      // Route de détails de compte
      GoRoute( 
        path: '/account-details',
        name: 'account-details',
        builder: (context, state) {
          final accountData = state.extra as Map<String, dynamic>? ?? {};
          return AccountDetailPage(accountData: accountData);
        },
      ),

      // Route 404 - Page non trouvée
      GoRoute(
        path: '/404',
        name: 'not-found',
        builder: (context, state) => const NotFoundPage(),
      ),
    ],
    
    // Gestion des erreurs
    errorBuilder: (context, state) => const NotFoundPage(),
  );

  // Logique de redirection
  Future<String?> _handleRedirect(
    BuildContext context,
    GoRouterState state,
  ) async {
    final String currentPath = state.uri.path;

    // Vérifier si l'utilisateur a déjà vu l'onboarding
    final prefs = await SharedPreferences.getInstance();
    final hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;

    // Si l'utilisateur a terminé l'onboarding et n'est pas sur /auth
    if (hasSeenOnboarding && currentPath == '/') {
      return '/auth';
    }

    // Pas de redirection nécessaire
    return null;
  }

  // === NOUVELLES MÉTHODES POUR LA NAVIGATION SANS '/' ===

  /// Navigue vers la page d'authentification
  static void goToAuth(BuildContext context) {
    // Utiliser goNamed pour aller directement à /auth (remplace l'URL au lieu d'empiler)
    context.goNamed('auth');
  }

  /// Navigue vers l'onboarding
  static void goToOnboarding(BuildContext context) {
    context.pushNamed('onboarding');
  }

  /// Navigue vers la page mot de passe oublié
  static void goToForgotPassword(BuildContext context) {
    context.pushNamed('forgot-password');
  }

  /// Navigue vers la page d'inscription
  static void goToRegister(BuildContext context) {
    context.pushNamed('register');
  }

  /// Navigue vers la page d'accueil
  static void goToHome(BuildContext context) {
    context.pushNamed('home');
  }

  /// Navigue vers la page bilan
  static void goToBilan(BuildContext context) {
    context.pushNamed('bilan');
  }

  /// Navigue vers la page historique
  static void goToHistorique(BuildContext context) {
    context.pushNamed('historique');
  }

  /// Navigue vers la page progression
  static void goToProgression(BuildContext context) {
    context.pushNamed('progression');
  }

  /// Navigue vers la page calendrier
  static void goToCalendrier(BuildContext context) {
    context.pushNamed('calendrier');
  }

  /// Navigue vers la page objectif
  static void goToObjectif(BuildContext context) {
    context.pushNamed('objectif');
  }

  /// Navigue vers la page des paramètres
  static void goToSettings(BuildContext context) {
    context.pushNamed('settings');
  }

  /// Navigue vers la page des notifications
  static void goToNotifications(BuildContext context) {
    context.pushNamed('notifications');
  }

  ///Navigue vers la page de mise a jour profil
  static void gotToUpadateProfil(BuildContext context) {
    context.pushNamed('updateprofil');
  }

  //Naviguer vers la page de changement de mot de passe
  static void goToChangePassword(BuildContext context) {
    context.pushNamed('changepassword');
  }

  //Naviguer vers la page de gestion de compte
  static void goToMyAccount(BuildContext context) {
    context.pushNamed('myaccount');
  }

  //Naviguer vers la page de détails de compte
  static void goToAccountDetails(BuildContext context, Map<String, dynamic> accountData) {
    context.pushNamed('account-details', extra: accountData);
  }

  /// Navigue vers la page 404
  static void goToNotFound(BuildContext context) {
    context.pushNamed('not-found');
  }

  // Méthode générique pour naviguer vers n'importe quelle route par son nom
  static void goToRoute(BuildContext context, String routeName) {
    context.pushNamed(routeName);
  }


}

// ==================== PAGE 404 ====================
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 80,
              color: Color(0xFFFF6B35),
            ),
            const SizedBox(height: 24),
            const Text(
              '404',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Page non trouvée',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white70,
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6B35),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Retour à l\'accueil',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}