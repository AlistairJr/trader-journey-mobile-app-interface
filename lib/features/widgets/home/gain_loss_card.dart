import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class GainLossCard extends StatelessWidget {
  final String averageGain;
  final String biggestGain;
  final String averageLoss;
  final String biggestLoss;

  const GainLossCard({
    super.key,
    required this.averageGain,
    required this.biggestGain,
    required this.averageLoss,
    required this.biggestLoss,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Ligne du haut - Gain moyen et Perte moyenne
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                value: averageGain,
                label: 'Gain moyen / Trade',
                color: AppTheme.successColor,
                icon: null,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _buildStatCard(
                value: averageLoss,
                label: 'Perte moyenne / Trade',
                color: AppTheme.errorColor,
                icon: null,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        // Ligne du bas - Plus gros gain et Plus grosse perte
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                value: biggestGain,
                label: 'Plus gros gain',
                color: AppTheme.successColor,
                icon: Icons.star,
                showArrow: true,
                isPositive: true,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _buildStatCard(
                value: biggestLoss,
                label: 'Plus grosse perte',
                color: AppTheme.errorColor,
                icon: Icons.star,
                showArrow: true,
                isPositive: false,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String value,
    required String label,
    required Color color,
    IconData? icon,
    bool showArrow = false,
    bool isPositive = true,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icône étoile avec flèche (si présent)
          if (icon != null) ...[
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  icon,
                  color: color,
                  size: 24.w,
                ),
                if (showArrow)
                  Positioned(
                    right: -6.w,
                    top: -4.h,
                    child: Icon(
                      isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                      color: color,
                      size: 12.w,
                    ),
                  ),
              ],
            ),
            SizedBox(height: 8.h),
          ],
          // Valeur
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: icon != null ? 18.sp : 22.sp,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
          SizedBox(height: 4.h),
          // Label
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