// my_account_page.dart (Mis à jour avec statut en ligne)
import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';
import 'package:trader_jorney/features/widgets/account/account_card.dart';
import 'package:trader_jorney/core/routing/app_router.dart';
import 'package:trader_jorney/features/pages/add_account_page.dart';
import 'package:trader_jorney/core/services/account_services.dart';
import 'package:trader_jorney/features/models/mt5_account_model.dart';

class MyAccountPage extends StatefulWidget {
  const MyAccountPage({super.key});

  @override
  State<MyAccountPage> createState() => _MyAccountPageState();
}

class _MyAccountPageState extends State<MyAccountPage> {
  final AccountService _accountService = AccountService();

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
          'Mes comptes MT5',
          style: AppTheme.h4.copyWith(color: AppTheme.textPrimaryColor),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppTheme.spacing16),
          child: Column(
            children: [
              Expanded(
                child: StreamBuilder<List<MT5AccountModel>>(
                  stream: _accountService.getAccounts(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          'Erreur de chargement: ${snapshot.error}',
                          style: TextStyle(color: AppTheme.errorColor),
                        ),
                      );
                    }

                    final accounts = snapshot.data ?? [];

                    if (accounts.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.account_balance_wallet_outlined,
                              size: 80,
                              color: AppTheme.textSecondaryColor.withOpacity(0.5),
                            ),
                            SizedBox(height: AppTheme.spacing16),
                            Text(
                              'Aucun compte MT5',
                              style: AppTheme.h5.copyWith(
                                color: AppTheme.textSecondaryColor,
                              ),
                            ),
                            SizedBox(height: AppTheme.spacing8),
                            Text(
                              'Ajoutez votre premier compte',
                              style: AppTheme.bodyMediumSecondary,
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: accounts.length,
                      itemBuilder: (context, index) {
                        final account = accounts[index];
                        return AccountCard(
                          accountName: account.alias,
                          balance: account.balanceFormatted,
                          isPrincipal: account.isPrincipal,
                          isOnline: account.isOnline,
                          onTap: () {
                            AppRouter.goToAccountDetails(
                              context,
                              account.toMap()..['id'] = account.id, // Include ID
                            );
                          },
                          index: index + 1,
                        );
                      },
                    );
                  },
                ),
              ),

              // Bouton "Ajouter un compte"
              Padding(
                padding: EdgeInsets.only(
                  top: AppTheme.spacing24,
                  bottom: AppTheme.spacing32,
                ),
                child: InkWell(
                  onTap: () async {
                     await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddAccountPage(),
                      ),
                    );
                    // StreamBuilder handles updates automatically
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_circle,
                        color: AppTheme.primaryColor,
                        size: AppTheme.iconMedium,
                      ),
                      SizedBox(width: AppTheme.spacing8),
                      Text(
                        'Ajouter un compte',
                        style: AppTheme.bodyLargePrimary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}