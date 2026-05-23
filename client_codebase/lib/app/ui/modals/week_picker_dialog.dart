import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';

// Returns the Monday of the selected week.
class WeekPickerDialog extends StatefulWidget {
  const WeekPickerDialog({
    required this.initialDate,
    required this.helpText,
    super.key,
    this.firstDate,
    this.lastDate,
  });

  final DateTime initialDate;
  final String helpText;
  final DateTime? firstDate;
  final DateTime? lastDate;

  // Returns null if dismissed.
  static Future<DateTime?> show(
    BuildContext context, {
    required String helpText,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) {
    return ModalService.showModal<DateTime>(
      customContext: context,
      modal: WeekPickerDialog(
        initialDate: initialDate ?? DateTime.now(),
        helpText: helpText,
        firstDate: firstDate,
        lastDate: lastDate,
      ),
    );
  }

  @override
  State<WeekPickerDialog> createState() => _WeekPickerDialogState();
}

class _WeekPickerDialogState extends State<WeekPickerDialog> {
  late DateTime _selectedWeekStart;
  late int _displayYear;
  late int _displayMonth;

  @override
  void initState() {
    super.initState();
    _selectedWeekStart = widget.initialDate.getStartOfWeek();
    _displayYear = widget.initialDate.year;
    _displayMonth = widget.initialDate.month;
  }

  List<DateTime> _getWeeksInMonth(int year, int month) {
    final weeks = <DateTime>[];
    final firstDayOfMonth = DateTime(year, month).getStartOfDay();
    final lastDayOfMonth = DateTime(year, month + 1, 0).getEndOfDay();

    // Start from the Monday of the week containing the first day of month
    var currentWeekStart = firstDayOfMonth.getStartOfWeek();

    // Include all weeks that have at least one day in the month
    while (currentWeekStart.isBefore(lastDayOfMonth) ||
        currentWeekStart.isAtSameMomentAs(lastDayOfMonth)) {
      weeks.add(currentWeekStart);
      currentWeekStart = currentWeekStart.add(const Duration(days: 7));
    }

    return weeks;
  }

  bool _isWeekDisabled(DateTime weekStart) {
    final weekEnd = weekStart.getEndOfWeek();
    if (widget.firstDate != null) {
      final firstWeekStart = widget.firstDate!.getStartOfWeek();
      if (weekEnd.isBefore(firstWeekStart)) return true;
    }
    if (widget.lastDate != null) {
      final lastWeekEnd = widget.lastDate!.getStartOfWeek().getEndOfWeek();
      if (weekStart.isAfter(lastWeekEnd)) return true;
    }
    return false;
  }

  bool _isCurrentWeek(DateTime weekStart) {
    final now = DateTime.now();
    final currentWeekStart = now.getStartOfWeek();
    return weekStart.year == currentWeekStart.year &&
        weekStart.month == currentWeekStart.month &&
        weekStart.day == currentWeekStart.day;
  }

  bool _isSelectedWeek(DateTime weekStart) {
    return weekStart.year == _selectedWeekStart.year &&
        weekStart.month == _selectedWeekStart.month &&
        weekStart.day == _selectedWeekStart.day;
  }

  void _onWeekTap(DateTime weekStart) {
    setState(() {
      _selectedWeekStart = weekStart;
    });
  }

  void _onConfirm() {
    context.pop(_selectedWeekStart.getStartOfWeek());
  }

  void _onCancel() {
    context.pop();
  }

  void _previousMonth() {
    setState(() {
      if (_displayMonth == 1) {
        _displayMonth = 12;
        _displayYear--;
      } else {
        _displayMonth--;
      }
    });
  }

  void _nextMonth() {
    setState(() {
      if (_displayMonth == 12) {
        _displayMonth = 1;
        _displayYear++;
      } else {
        _displayMonth++;
      }
    });
  }

  String _formatWeekRange(DateTime weekStart) {
    final weekEnd = weekStart.getEndOfWeek();
    final startDay = weekStart.day;
    final endDay = weekEnd.day;
    final startMonth = weekStart.getMonthName().substring(0, 3);
    final endMonth = weekEnd.getMonthName().substring(0, 3);

    if (weekStart.month == weekEnd.month) {
      return '$startDay - $endDay $startMonth';
    } else {
      return '$startDay $startMonth - $endDay $endMonth';
    }
  }

  @override
  Widget build(BuildContext context) {
    final weeks = _getWeeksInMonth(_displayYear, _displayMonth);

    return BaseModal(
      title: widget.helpText,
      centerTitle: true,
      showCloseButton: false,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Month navigation
          _buildMonthNavigation(),
          const SizedBox(height: AppSpacing.sm),
          // Week list
          _buildWeekList(weeks),
        ],
      ),
      actions: [
        AppButton.text(text: 'Cancel', onPressed: _onCancel),
        AppButton.text(text: 'Select', onPressed: _onConfirm, boldText: true),
      ],
    );
  }

  Widget _buildMonthNavigation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppIconButton(
          icon: Icons.chevron_left,
          iconColor: AppColorType.textPrimary,
          onPressed: _previousMonth,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: AppText.body(
            '${DateTime(_displayYear, _displayMonth).getMonthName()} $_displayYear',
            boldText: true,
          ),
        ),
        AppIconButton(
          icon: Icons.chevron_right,
          iconColor: AppColorType.textPrimary,
          onPressed: _nextMonth,
        ),
      ],
    );
  }

  Widget _buildWeekList(List<DateTime> weeks) {
    return Column(
      children: weeks.map((weekStart) {
        final isDisabled = _isWeekDisabled(weekStart);
        final isCurrent = _isCurrentWeek(weekStart);
        final isSelected = _isSelectedWeek(weekStart);

        return _buildWeekRow(
          weekStart: weekStart,
          isDisabled: isDisabled,
          isCurrent: isCurrent,
          isSelected: isSelected,
        );
      }).toList(),
    );
  }

  Widget _buildWeekRow({
    required DateTime weekStart,
    required bool isDisabled,
    required bool isCurrent,
    required bool isSelected,
  }) {
    AppColorType? backgroundColorType;
    AppColorType? textColorType;

    if (isSelected) {
      backgroundColorType = AppColorType.primary;
      textColorType = AppColorType.backgroundColor;
    } else if (isDisabled) {
      textColorType = AppColorType.textDark;
    } else {
      textColorType = AppColorType.textPrimary;
    }

    final weekNumber = weekStart.getWeekNumber();
    final weekRange = _formatWeekRange(weekStart);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
      child: AppContainer(
        onTap: isDisabled ? null : () => _onWeekTap(weekStart),
        customRadius: AppRadius.smallRadius,
        backgroundColor: backgroundColorType,
        showBorder: isCurrent && !isSelected,
        borderColor: isCurrent && !isSelected ? AppColorType.primary : null,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 100,
              child: AppText.body(
                'Week $weekNumber',
                boldText: true,
                colorType: textColorType,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AppText.body(
                weekRange,
                colorType: isSelected
                    ? AppColorType.backgroundColor
                    : AppColorType.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
