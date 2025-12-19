import 'package:flutter/material.dart' hide DateRangePickerDialog;
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:trader_jorney/core/services/home_stats_service.dart';
import 'package:trader_jorney/core/services/account_services.dart';
import 'package:trader_jorney/features/models/mt5_account_model.dart';

import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/features/pages/add_account_page.dart';
import 'package:trader_jorney/features/widgets/home/home_app_bar.dart';
import 'package:trader_jorney/features/widgets/home/period_selector.dart';
import 'package:trader_jorney/features/widgets/home/account_card.dart';
import 'package:trader_jorney/features/widgets/home/stat_card.dart';
import 'package:trader_jorney/core/routing/app_router.dart';
import 'package:trader_jorney/features/widgets/home/symbol_card.dart';
import 'package:trader_jorney/features/widgets/home/positions_card.dart';
import 'package:trader_jorney/features/widgets/home/gain_loss_card.dart';
import 'package:trader_jorney/features/widgets/home/date_range_picker_dialog.dart';
import 'package:trader_jorney/features/widgets/home/section_header.dart';
import 'package:intl/intl.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final AccountService _accountService = AccountService();
  final HomeStatsService _homeStatsService = HomeStatsService();

  Future<void> _selectDateRange() async {
    await showDialog(
      context: context,
      builder: (context) => DateRangePickerDialog(
        onConfirm: (start, end) {
          setState(() {
            _startDate = start;
            _endDate = end;
          });
        },
      ),
    );
  }

  void _handleNavigation(String route) {
    Navigator.pop(context);

    if (route == '/logout') {
      AppRouter.goToAuth(context);
      return;
    }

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
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppTheme.backgroundColor,
      appBar: HomeAppBar(
        userName: user?.displayName ?? 'Utilisateur',
        onMenuPressed: () => _scaffoldKey.currentState?.openDrawer(),
        onNotificationPressed: () => AppRouter.goToNotifications(context),
        onSettingsPressed: () => AppRouter.goToSettings(context),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppTheme.spacing20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PeriodSelector(
                startDate: _startDate,
                endDate: _endDate,
                onTap: _selectDateRange,
              ),

              SizedBox(height: AppTheme.spacing24),

              const SectionHeader(title: 'Compte'),
              SizedBox(height: AppTheme.spacing12),
              StreamBuilder<List<MT5AccountModel>>(
                stream: _accountService.getAccounts(),
                builder: (context, accountSnapshot) {
                  if (accountSnapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (accountSnapshot.hasError) {
                    return Text('Erreur: ${accountSnapshot.error}');
                  }
                  if (!accountSnapshot.hasData || accountSnapshot.data!.isEmpty) {
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddAccountPage(),
                        ),
                      ),
                      child: const AccountCard(
                        accountName: 'Aucun compte trouvé',
                        accountNumber: 'Veuillez en ajouter un',
                        lastUpdate: '',
                        capital: '\$0.00',
                        isDemo: false,
                        exposurePercentage: '0%',
                        exposureAmount: '\$0',
                        gainLossPercentage: '0%',
                        gainLossAmount: '\$0',
                        exposureIsPositive: false,
                        gainLossIsPositive: false,
                      ),
                    );
                  }

                  final accounts = accountSnapshot.data!;
                  final principalAccount = accounts.firstWhere(
                    (acc) => acc.isPrincipal,
                    orElse: () => accounts.first,
                  );

                  return StreamBuilder<Map<String, dynamic>>(
                    stream: _homeStatsService.getAccountStats(),
                    builder: (context, statsSnapshot) {
                      final stats = statsSnapshot.data ?? {};
                      
                      return AccountCard(
                        accountName: principalAccount.alias,
                        accountNumber: principalAccount.mt5ID,
                        lastUpdate: principalAccount.lastUpdateFormatted,
                        capital: principalAccount.balanceFormatted,
                        isDemo: principalAccount.type == 'Démo',
                        exposurePercentage: stats['exposurePercent'] ?? principalAccount.exposurePercentFormatted,
                        exposureAmount: stats['exposureAmount'] ?? principalAccount.exposureAmountFormatted, 
                        gainLossPercentage: (stats['floatingProfit'] != null && principalAccount.balance > 0)
                            ? '${((stats['floatingProfit'] as double) / principalAccount.balance * 100).toStringAsFixed(1)}%'
                            : '0%',
                        gainLossAmount: stats['floatingProfitFormatted'] ?? principalAccount.profitFormatted,
                        exposureIsPositive: stats['exposureIsPositive'] ?? true,
                        gainLossIsPositive: stats['floatingProfitIsPositive'] ?? principalAccount.isProfitable,
                      );
                    },
                  );
                },
              ),

              SizedBox(height: AppTheme.spacing24),

              const SectionHeader(title: 'General'),
              SizedBox(height: AppTheme.spacing12),
              StreamBuilder<Map<String, dynamic>>(
                stream: _homeStatsService.getGeneralStats(_startDate, _endDate),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final stats = snapshot.data ?? {};
                  return Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          icon: Icons.account_balance_wallet_outlined,
                          value: stats['totalDeposit'] ?? NumberFormat.currency(symbol: '\$').format(0),
                          label: 'Depot total',
                          iconColor: AppTheme.primaryColor,
                        ),
                      ),
                      SizedBox(width: AppTheme.spacing12),
                      Expanded(
                        child: StatCard(
                          icon: Icons.arrow_upward,
                          value: stats['totalWithdrawal'] ?? NumberFormat.currency(symbol: '\$').format(0),
                          label: 'Retrait total',
                          iconColor: AppTheme.primaryColor,
                        ),
                      ),
                      SizedBox(width: AppTheme.spacing12),
                      Expanded(
                        child: StatCard(
                          icon: Icons.trending_up,
                          value: stats['totalProfit'] ?? NumberFormat.currency(symbol: '\$').format(0),
                          label: 'Gain/Perte Total',
                          iconColor: (stats['totalProfitIsPositive'] ?? true)
                              ? AppTheme.successColor
                              : AppTheme.errorColor,
                        ),
                      ),
                    ],
                  );
                },
              ),

              SizedBox(height: AppTheme.spacing24),

              const SectionHeader(title: 'Symbole'),
              SizedBox(height: AppTheme.spacing12),
              StreamBuilder<Map<String, dynamic>>(
                stream: _homeStatsService.getSymbolStats(_startDate, _endDate),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final stats = snapshot.data ?? {};
                  return SymbolCard(
                    mostTradedCount: stats['mostTradedCount'] ?? '0',
                    mostTradedSymbol: stats['mostTradedSymbol'] ?? 'N/A',
                    mostGainAmount: stats['mostGainAmount'] ?? NumberFormat.currency(symbol: '\$').format(0),
                    mostGainSymbol: stats['mostGainSymbol'] ?? 'N/A',
                    mostLossAmount: stats['mostLossAmount'] ?? NumberFormat.currency(symbol: '\$').format(0),
                    mostLossSymbol: stats['mostLossSymbol'] ?? 'N/A',
                  );
                },
              ),

              SizedBox(height: AppTheme.spacing24),

              const SectionHeader(title: 'Positions'),
              SizedBox(height: AppTheme.spacing12),
              StreamBuilder<Map<String, dynamic>>(
                stream: _homeStatsService.getPositionsStats(_startDate, _endDate),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final stats = snapshot.data ?? {};
                  return PositionsCard(
                    totalPositions: stats['totalPositions'] ?? '0',
                    successRate: stats['successRate'] ?? '0.0% de réussite',
                    buyPositions: stats['buyPositions'] ?? '0',
                    buyPercentage: stats['buyPercentage'] ?? '0%',
                    buyIsPositive: stats['buyIsPositive'] ?? false,
                    sellPositions: stats['sellPositions'] ?? '0',
                    sellPercentage: stats['sellPercentage'] ?? '0%',
                    sellIsPositive: stats['sellIsPositive'] ?? false,
                  );
                },
              ),

              SizedBox(height: AppTheme.spacing24),

              const SectionHeader(title: 'Gain/Perte'),
              SizedBox(height: AppTheme.spacing12),
              StreamBuilder<Map<String, dynamic>>(
                stream: _homeStatsService.getGainLossStats(_startDate, _endDate),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final stats = snapshot.data ?? {};
                  return GainLossCard(
                    averageGain: stats['averageGain'] ?? NumberFormat.currency(symbol: '\$').format(0),
                    biggestGain: stats['biggestGain'] ?? NumberFormat.currency(symbol: '\$').format(0),
                    averageLoss: stats['averageLoss'] ?? NumberFormat.currency(symbol: '\$').format(0),
                    biggestLoss: stats['biggestLoss'] ?? NumberFormat.currency(symbol: '\$').format(0),
                  );
                },
              ),

              SizedBox(height: AppTheme.spacing24),
            ],
          ),
        ),
      ),
    );
  }
}