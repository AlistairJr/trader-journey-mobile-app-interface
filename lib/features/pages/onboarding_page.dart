import 'package:flutter/material.dart';
import 'package:trader_jorney/core/routing/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import '../models/onboarding_content.dart';
import '../widgets/onboarding/onboarding_page_item.dart';
import '../widgets/onboarding/onboarding_indicator.dart';
import '../widgets/onboarding/onboarding_navigation_buttons.dart';
import '../widgets/onboarding/onboarding_skip_button.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingContent> _pages = const [
    OnboardingContent(
      image: 'assets/icons/Onboarding1.svg',
      title: 'Suivi en temps réel',
      description:
          'Bienvenu(e) sur Trading Journey ! Suivez vos performances de trading en toute simplicité. Obtenez des bilans automatiques, des statistiques détaillées et un suivi de votre capital en temps réel, où que vous soyez.',
    ),
    OnboardingContent(
      image: 'assets/icons/Onboarding2.svg',
      title: 'Analyse simplifiée',
      description:
          'Optimisez vos décisions de trading ! Grâce à Trading Journey, accédez à des graphiques représentatifs et des données organisées pour visualiser vos gains, pertes et évolutions. Facilitez vos analyses sans complexité technique.',
    ),
    OnboardingContent(
      image: 'assets/icons/Onboarding3.svg',
      title: 'Objectifs et alertes',
      description:
          'Restez informé(e) et motivé(e). Fixez-vous des objectifs, recevez des alertes personnalisées, et suivez vos progrès au quotidien. Avec Trading Journey, vous êtes accompagné pour atteindre vos ambitions financières.',
    ),
  ];

  void _onPageChanged(int page) => setState(() => _currentPage = page);

  void _nextPage() async {
    final currentPageIndex = _pageController.hasClients
        ? (_pageController.page?.round() ?? _currentPage)
        : _currentPage;

    if (currentPageIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('hasSeenOnboarding', true);
      if (mounted) {
        AppRouter.goToAuth(context);
      }
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skip() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
    if (mounted) {
      AppRouter.goToAuth(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(AppTheme.spacing16),
              child: OnboardingSkipButton(onSkip: _skip),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _pages.length,
                itemBuilder: (context, index) =>
                    OnboardingPageItem(content: _pages[index]),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: AppTheme.spacing24),
              child: OnboardingIndicator(
                itemCount: _pages.length,
                currentPage: _currentPage,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppTheme.spacing24),
              child: OnboardingNavigationButtons(
                currentPage: _currentPage,
                totalPages: _pages.length,
                onNext: _nextPage,
                onPrevious: _previousPage,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
