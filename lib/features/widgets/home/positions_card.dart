import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class PositionsCard extends StatelessWidget {
  final String totalPositions;
  final String successRate;
  final String buyPositions;
  final String buyPercentage;
  final bool buyIsPositive;
  final String sellPositions;
  final String sellPercentage;
  final bool sellIsPositive;

  const PositionsCard({
    super.key,
    required this.totalPositions,
    required this.successRate,
    required this.buyPositions,
    required this.buyPercentage,
    required this.buyIsPositive,
    required this.sellPositions,
    required this.sellPercentage,
    required this.sellIsPositive,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Carte gauche - Positions totales
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 16.h,
              ),
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    totalPositions,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Positions totales',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.successColor,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      successRate,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(width: 8.w),
          
          // Colonne droite - 2 cartes séparées
          Expanded(
            child: Column(
              children: [
                // Carte Position d'achat
                Expanded(
                  child: _buildPositionCard(
                    value: buyPositions,
                    percentage: buyPercentage,
                    label: "Position d'achat",
                    isPositive: buyIsPositive,
                  ),
                ),
                SizedBox(height: 8.h),
                // Carte Position de ventes
                Expanded(
                  child: _buildPositionCard(
                    value: sellPositions,
                    percentage: sellPercentage,
                    label: 'Position de ventes',
                    isPositive: sellIsPositive,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPositionCard({
    required String value,
    required String percentage,
    required String label,
    required bool isPositive,
  }) {
    final color = isPositive ? AppTheme.successColor : AppTheme.errorColor;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 10.h,
      ),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimaryColor,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  '($percentage)',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimaryColor,
                  ),
                ),
                SizedBox(width: 4.w),
                Icon(
                  isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                  color: AppTheme.primaryColor,
                  size: 14.w,
                ),
              ],
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              color: AppTheme.textSecondaryColor,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}