import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class SymbolCard extends StatelessWidget {
  final String mostTradedCount;
  final String mostTradedSymbol;
  final String mostGainAmount;
  final String mostGainSymbol;
  final String mostLossAmount;
  final String mostLossSymbol;

  const SymbolCard({
    super.key,
    required this.mostTradedCount,
    required this.mostTradedSymbol,
    required this.mostGainAmount,
    required this.mostGainSymbol,
    required this.mostLossAmount,
    required this.mostLossSymbol,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Le plus tradé
        Expanded(
          child: _buildSymbolStat(
            topValue: mostTradedCount,
            topLabel: 'Trades',
            symbol: mostTradedSymbol,
            description: 'Le plus tradé',
            valueColor: AppTheme.textPrimaryColor,
          ),
        ),
        SizedBox(width: 8.w),
        // Le plus de gain
        Expanded(
          child: _buildSymbolStat(
            topValue: mostGainAmount,
            topLabel: null,
            symbol: mostGainSymbol,
            description: 'Le plus de gain',
            valueColor: AppTheme.successColor,
          ),
        ),
        SizedBox(width: 8.w),
        // Le plus de perte
        Expanded(
          child: _buildSymbolStat(
            topValue: mostLossAmount,
            topLabel: null,
            symbol: mostLossSymbol,
            description: 'Le plus de perte',
            valueColor: AppTheme.errorColor,
          ),
        ),
      ],
    );
  }

  Widget _buildSymbolStat({
    required String topValue,
    String? topLabel,
    required String symbol,
    required String description,
    required Color valueColor,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Valeur principale avec label optionnel
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Text(
                  topValue,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: valueColor,
                  ),
                ),
                if (topLabel != null) ...[
                  SizedBox(width: 4.w),
                  Text(
                    topLabel,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppTheme.textSecondaryColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 4.h),
          // Symbole
          Text(
            symbol,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimaryColor,
            ),
          ),
          SizedBox(height: 2.h),
          // Description
          Text(
            description,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: TextStyle(
              fontSize: 10.sp,
              color: AppTheme.textSecondaryColor,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}