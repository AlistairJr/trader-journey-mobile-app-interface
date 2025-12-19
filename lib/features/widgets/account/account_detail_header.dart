import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class AccountDetailHeader extends StatelessWidget {
  final String accountHolderName;
  final String accountNumber;
  final String lastUpdate;
  final String totalCapital;
  final bool isPrincipal;

  const AccountDetailHeader({
    super.key,
    required this.accountHolderName,
    required this.accountNumber,
    required this.lastUpdate,
    required this.totalCapital,
    this.isPrincipal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Card principale
        Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: AppTheme.shadowColor.withOpacity(0.25),
                blurRadius: 8.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header ligne (nom gauche / dernier update droite)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nom + numéro
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            accountHolderName,
                            style: TextStyle(
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            accountNumber,
                            style: TextStyle(
                              color: AppTheme.textPrimaryColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 20.sp,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Last update + menu
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Der. mise à jour',
                          style: TextStyle(
                            color: AppTheme.textSecondaryColor,
                            fontSize: 11.sp,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          lastUpdate,
                          style: TextStyle(
                            color: AppTheme.textSecondaryColor,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 8.w),
                  ],
                ),
              ),

              // Bande centrale pour le capital
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.accountHeaderColor,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(12.r)),
                ),
                padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 14.w),
                child: Column(
                  children: [
                    Text(
                      'Capital total',
                      style: TextStyle(
                        color: AppTheme.primaryColor.withOpacity(0.9),
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      totalCapital,
                      style: TextStyle(
                        color: AppTheme.textPrimaryColor,
                        fontSize: 36.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

      ],
    );
  }
}