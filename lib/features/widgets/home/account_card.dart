import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class AccountCard extends StatelessWidget {
  final String accountName;
  final String accountNumber;
  final String lastUpdate;
  final String capital;
  final bool isDemo;
  final String exposurePercentage;
  final String exposureAmount;
  final bool exposureIsPositive;
  final String gainLossPercentage;
  final String gainLossAmount;
  final bool gainLossIsPositive;

  const AccountCard({
    super.key,
    required this.accountName,
    required this.accountNumber,
    required this.lastUpdate,
    required this.capital,
    required this.isDemo,
    required this.exposurePercentage,
    required this.exposureAmount,
    required this.exposureIsPositive,
    required this.gainLossPercentage,
    required this.gainLossAmount,
    required this.gainLossIsPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppTheme.spacing20),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // left: name + account number
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    accountName,
                    style: AppTheme.bodyMediumStyle.copyWith(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    accountNumber,
                    style: AppTheme.h4.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 20.sp,
                      color: AppTheme.textPrimaryColor,
                    ),
                  ),
                ],
              ),

              // right: last update (small, right aligned)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Der. mise à jour',
                    style: AppTheme.captionStyle.copyWith(
                      color: AppTheme.textSecondaryColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    lastUpdate,
                    style: AppTheme.bodySmallStyle.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          SizedBox(height: AppTheme.spacing24),
          
          // Capital Section (centered)
          Center(
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Capital',
                      style: AppTheme.bodySmallStyle.copyWith(
                        color: AppTheme.textSecondaryColor,
                        fontSize: 13.sp,
                      ),
                    ),
                    SizedBox(width: AppTheme.spacing12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: isDemo ? AppTheme.primaryColor : AppTheme.successColor,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        isDemo ? 'Demo' : 'Réel',
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: AppTheme.spacing8),
                
                Text(
                  capital,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 40.sp,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimaryColor,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: AppTheme.spacing24),
          
          // Stats Row with small cards
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'Pourcentage d\'exposition',
                  percentage: exposurePercentage,
                  amount: exposureAmount,
                  isPositive: exposureIsPositive,
                ),
              ),
              Container(
                width: 1.w,
                height: 60.h,
                color: AppTheme.backgroundColor.withOpacity(0.25),
                margin: EdgeInsets.symmetric(horizontal: AppTheme.spacing12),
              ),
              Expanded(
                child: _buildStatCard(
                  title: 'Gain / Perte en cours',
                  percentage: gainLossPercentage,
                  amount: gainLossAmount,
                  isPositive: gainLossIsPositive,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String percentage,
    required String amount,
    required bool isPositive,
  }) {
    final statColor = isPositive ? AppTheme.successColor : AppTheme.errorColor;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppTheme.spacing12, vertical: AppTheme.spacing12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppTheme.textSecondaryColor,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                percentage,
                style: TextStyle(
                  color: statColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(width: 6.w),
              Icon(
                isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                color: statColor,
                size: 14.w,
              ),
              SizedBox(width: 10.w),
              Text(
                amount,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                  color: AppTheme.textPrimaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}