import 'package:flutter/material.dart';
import 'package:scope/app/ui/modals/month_picker_dialog.dart';
import 'package:scope/app/ui/modals/week_picker_dialog.dart';
import 'package:scope/app/ui/modals/year_picker_dialog.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class DatePickerService {
  // Returns the start of the period (day, Monday of week, 1st of month,
  // Jan 1 of year) or null if cancelled.
  static Future<DateTime?> selectDate(
    BuildContext context, {

    required String helpText,
    TimePeriodType periodType = TimePeriodType.day,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    switch (periodType) {
      case TimePeriodType.day:
        final result = await _showDayPicker(
          context,
          helpText: helpText,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
        return result?.getStartOfDay();

      case TimePeriodType.week:
        final result = await WeekPickerDialog.show(
          context,
          helpText: helpText,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
        return result?.getStartOfDay();

      case TimePeriodType.month:
        final result = await MonthPickerDialog.show(
          context,
          helpText: helpText,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
        return result?.getStartOfDay();

      case TimePeriodType.year:
        final result = await YearPickerDialog.show(
          context,
          helpText: helpText,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
        return result?.getStartOfDay();
    }
  }

  static Future<DateTime?> _showDayPicker(
    BuildContext context, {
    required String helpText,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    return showDatePicker(
      context: context,
      barrierColor: Colors.black87,
      confirmText: 'Select',
      helpText: helpText,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      initialDate: initialDate ?? DateTime.now().getStartOfDay(),
      firstDate:
          firstDate ??
          DateTime.now().getStartOfDay().subtract(
            const Duration(days: 365 * 1000),
          ),
      lastDate:
          lastDate ??
          DateTime.now().getStartOfDay().add(const Duration(days: 365 * 1000)),
      builder: (context, child) {
        final appColors = Theme.of(context).extension<AppColors>();
        final primaryColor = appColors!.primary;
        final textPrimaryColor = appColors.textPrimary;
        final backgroundColor = appColors.getColor(
          AppColorType.backgroundColor,
        );

        return Theme(
          data: Theme.of(context).copyWith(
            datePickerTheme: DatePickerThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.baseRadius),
              ),
              backgroundColor: backgroundColor,
              // Header text style (currently selected date)
              headerHeadlineStyle: AppTextStyles.title,
              // Selected date color
              dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return appColors.textDark; // Disabled days are gray
                }
                if (states.contains(WidgetState.selected)) {
                  return backgroundColor; // Text color on selected date
                }
                return textPrimaryColor; // Unselected days
              }),
              dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return primaryColor; // Background of selected date
                }
                return null;
              }),
              // Current date (today) color
              todayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return backgroundColor;
                }
                return primaryColor; // Current date indicator
              }),
              todayBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return primaryColor;
                }
                return null;
              }),
              todayBorder: BorderSide(color: primaryColor),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryColor, // Select and Cancel buttons
              ),
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
