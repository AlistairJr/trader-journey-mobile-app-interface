// account_card.dart
import 'package:flutter/material.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class AccountCard extends StatelessWidget {
  final String accountName;
  final String balance;
  final bool isPrincipal;
  final bool isOnline;
  final VoidCallback onTap;
  final int index;

  const AccountCard({
    super.key,
    required this.accountName,
    required this.balance,
    required this.isPrincipal,
    this.isOnline = false,
    required this.onTap,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      child: Container(
        margin: EdgeInsets.only(bottom: AppTheme.spacing12),
        padding: EdgeInsets.all(AppTheme.spacing16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          border: Border.all(
            color: isPrincipal
                ? AppTheme.primaryColor.withOpacity(0.3)
                : AppTheme.dividerColor,
            width: isPrincipal ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Indicateur de statut en ligne
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: isOnline 
                    ? AppTheme.successColor 
                    : AppTheme.textSecondaryColor.withOpacity(0.3),
                shape: BoxShape.circle,
                boxShadow: isOnline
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
            SizedBox(width: AppTheme.spacing12),

            // Informations du compte (avec Expanded pour éviter l'overflow)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ligne 1 : Nom du compte et badge Principal
                  Row(
                    mainAxisSize: MainAxisSize.min, // Use minimum space
                    children: [
                      Flexible(
                        fit: FlexFit.loose, // Ensure it shrinks
                        child: Text(
                          '$accountName $index',
                          style: AppTheme.bodyLargeStyle.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          softWrap: false, // Force single line
                        ),
                      ),
                      if (isPrincipal) ...[
                        SizedBox(width: AppTheme.spacing8),
                        // Wrap badge in Flexible just in case text + badge > screen width
                        Flexible( 
                          flex: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Principal',
                              style: AppTheme.bodySmallStyle.copyWith(
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 10,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: AppTheme.spacing4),
                  
                  // Ligne 2 : Balance et statut
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          balance,
                          style: AppTheme.bodyMediumStyle.copyWith(
                            color: AppTheme.textSecondaryColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppTheme.spacing8),
                        child: Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppTheme.textSecondaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Text(
                        isOnline ? 'En ligne' : 'Hors ligne',
                        style: AppTheme.bodySmallStyle.copyWith(
                          color: isOnline
                              ? AppTheme.successColor
                              : AppTheme.textSecondaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Icône de navigation
            SizedBox(width: AppTheme.spacing8),
            Icon(
              Icons.chevron_right,
              color: AppTheme.textSecondaryColor,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}