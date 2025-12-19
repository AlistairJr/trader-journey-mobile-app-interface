import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trader_jorney/core/utils/app_theme.dart';

class DateRangePickerDialog extends StatefulWidget {
  final Function(DateTime start, DateTime end) onConfirm;

  const DateRangePickerDialog({
    super.key,
    required this.onConfirm,
  });

  @override
  State<DateRangePickerDialog> createState() => _DateRangePickerDialogState();
}

class _DateRangePickerDialogState extends State<DateRangePickerDialog> {
  DateTime _displayedMonth = DateTime.now();
  DateTime? _selectedStart;
  DateTime? _selectedEnd;

  void _previousMonth() {
    setState(() {
      _displayedMonth = DateTime(_displayedMonth.year, _displayedMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _displayedMonth = DateTime(_displayedMonth.year, _displayedMonth.month + 1);
    });
  }

  void _selectDate(DateTime date) {
    setState(() {
      if (_selectedStart == null || (_selectedStart != null && _selectedEnd != null)) {
        _selectedStart = date;
        _selectedEnd = null;
      } else if (_selectedStart != null && _selectedEnd == null) {
        if (date.isBefore(_selectedStart!)) {
          _selectedEnd = _selectedStart;
          _selectedStart = date;
        } else {
          _selectedEnd = date;
        }
      }
    });
  }

  bool _isInRange(DateTime date) {
    if (_selectedStart == null || _selectedEnd == null) return false;
    return date.isAfter(_selectedStart!.subtract(const Duration(days: 1))) && 
           date.isBefore(_selectedEnd!.add(const Duration(days: 1)));
  }

  bool _isStartDate(DateTime date) {
    if (_selectedStart == null) return false;
    return _isSameDay(date, _selectedStart!);
  }

  bool _isEndDate(DateTime date) {
    if (_selectedEnd == null) return false;
    return _isSameDay(date, _selectedEnd!);
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateTime(_displayedMonth.year, _displayedMonth.month + 1, 0).day;
    final firstDayOfMonth = DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final startWeekday = firstDayOfMonth.weekday;

    return Dialog(
      backgroundColor: AppTheme.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header avec navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Bouton précédent
                _buildNavigationButton(Icons.chevron_left, _previousMonth),
                // Mois et année
                Row(
                  children: [
                    _buildHeaderChip(_getMonthName(_displayedMonth.month)),
                    SizedBox(width: 8.w),
                    _buildHeaderChip(_displayedMonth.year.toString()),
                  ],
                ),
                // Bouton suivant
                _buildNavigationButton(Icons.chevron_right, _nextMonth),
              ],
            ),
            
            SizedBox(height: 24.h),

            // Jours de la semaine
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'].map((day) {
                return SizedBox(
                  width: 36.w,
                  child: Text(
                    day,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimaryColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              }).toList(),
            ),
            
            SizedBox(height: 12.h),

            // Grille du calendrier
            SizedBox(
              height: 260.h,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: 1,
                ),
                itemCount: 42,
                itemBuilder: (context, index) {
                  final dayOffset = index - (startWeekday - 1);
                  
                  // Jours du mois précédent ou suivant
                  if (dayOffset < 0 || dayOffset >= daysInMonth) {
                    final isBeforeMonth = dayOffset < 0;
                    final DateTime date;
                    if (isBeforeMonth) {
                      final prevMonth = DateTime(_displayedMonth.year, _displayedMonth.month, 0);
                      date = DateTime(_displayedMonth.year, _displayedMonth.month - 1, prevMonth.day + dayOffset + 1);
                    } else {
                      date = DateTime(_displayedMonth.year, _displayedMonth.month + 1, dayOffset - daysInMonth + 1);
                    }
                    return Center(
                      child: Text(
                        date.day.toString(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppTheme.textSecondaryColor.withOpacity(0.4),
                        ),
                      ),
                    );
                  }

                  final date = DateTime(_displayedMonth.year, _displayedMonth.month, dayOffset + 1);
                  final isStart = _isStartDate(date);
                  final isEnd = _isEndDate(date);
                  final isInRange = _isInRange(date) && !isStart && !isEnd;

                  return GestureDetector(
                    onTap: () => _selectDate(date),
                    child: Container(
                      margin: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        // Fond orange pour les jours dans la plage
                        color: isInRange 
                            ? AppTheme.primaryColor.withOpacity(0.3)
                            : isEnd
                                ? AppTheme.primaryColor
                                : Colors.transparent,
                        // Bordure pour start et end
                        border: isStart || isEnd
                            ? Border.all(
                                color: AppTheme.primaryColor,
                                width: 2.w,
                              )
                            : null,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Center(
                        child: Text(
                          (dayOffset + 1).toString(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: isInRange || isEnd
                                ? AppTheme.textPrimaryColor
                                : isStart
                                    ? AppTheme.primaryColor
                                    : AppTheme.textPrimaryColor.withOpacity(0.8),
                            fontWeight: isStart || isEnd
                                ? FontWeight.w700
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            SizedBox(height: 20.h),

            // Boutons
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      backgroundColor: AppTheme.surfaceColor,
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      'Annuler',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimaryColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _selectedStart != null && _selectedEnd != null
                        ? () {
                            widget.onConfirm(_selectedStart!, _selectedEnd!);
                            Navigator.pop(context);
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      disabledBackgroundColor: AppTheme.primaryColor.withOpacity(0.4),
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Confirmer',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 8.h,
      ),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimaryColor,
            ),
          ),
          SizedBox(width: 4.w),
          Icon(
            Icons.keyboard_arrow_down,
            color: AppTheme.primaryColor,
            size: 16.w,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButton(IconData icon, VoidCallback onPressed) {
    return Container(
      width: 36.w,
      height: 36.w,
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: Icon(
          icon,
          color: AppTheme.primaryColor,
          size: 24.w,
        ),
        onPressed: onPressed,
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
}