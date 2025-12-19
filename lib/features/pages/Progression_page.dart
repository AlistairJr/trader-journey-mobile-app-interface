import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trader_jorney/core/routing/app_router.dart';

import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/features/widgets/app_drawer.dart';
import 'package:trader_jorney/features/widgets/progession/progression_app_bar.dart';

class ProgressionPage extends StatefulWidget {
  const ProgressionPage({super.key});

  @override
  State<ProgressionPage> createState() => _ProgressionPageState();
}

class _ProgressionPageState extends State<ProgressionPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  
  void _handleNavigation(String route) {
    // Ferme le drawer d'abord
    Navigator.pop(context);
    
    // Gère la déconnexion (redirige vers la page d'authentification)
    if (route == '/logout') {
      // TODO: Implémenter la logique de déconnexion (vider le token, etc.)
      AppRouter.goToAuth(context);
      return;
    }

    // Navigue vers la route demandée si ce n'est pas la page actuelle
    final currentRoute = GoRouter.of(context).routerDelegate.currentConfiguration.uri.path;
    if (route != currentRoute) {
      if (route == '/') {
        AppRouter.goToOnboarding(context); 
      } else {
        AppRouter.goToRoute(context, route.substring(1)); 
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    
    final currentPath = GoRouter.of(context).routerDelegate.currentConfiguration.uri.path;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppTheme.backgroundColor,
      drawer: AppDrawer(
        userName: 'Daïna',
        userEmail: 'example@gmail.com',
        currentRoute: currentPath,
        onNavigate: _handleNavigation,
      ),
        appBar: ProgressionAppBar(userName: 'Progression',
        onMenuPressed:() => _scaffoldKey.currentState?.openDrawer(),
        onNotificationPressed: () => AppRouter.goToNotifications(context),
        onSettingsPressed: () => AppRouter.goToSettings(context),
      )
    );
  }
  
  
}