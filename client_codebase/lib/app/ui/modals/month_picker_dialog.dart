import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';

// Returns the first day of the selected month.
class MonthPickerDialog extends StatefulWidget {
  const MonthPickerDialog({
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
      modal: MonthPickerDialog(
        initialDate: initialDate ?? DateTime.now(),
        helpText: helpText,
        firstDate: firstDate,
        lastDate: lastDate,
      ),
    );
  }

  @override
  State<MonthPickerDialog> createState() => _MonthPickerDialogState();
}

class _MonthPickerDialogState extends State<MonthPickerDialog> {
  late int _selectedYear;
  late int _selectedMonth;
  late int _displayYear;

  static const List<String> _monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  @override
  void initState() {
    super.initState();
    _selectedYear = widget.initialDate.year;
    _selectedMonth = widget.initialDate.month;
    _displayYear = _selectedYear;
  }

  bool _isMonthDisabled(int year, int month) {
    final date = DateTime(year, month).getStartOfMonth();
    if (widget.firstDate != null) {
      final firstMonth = widget.firstDate!.getStartOfMonth();
      if (date.isBefore(firstMonth)) return true;
    }
    if (widget.lastDate != null) {
      final lastMonth = widget.lastDate!.getStartOfMonth();
      if (date.isAfter(lastMonth)) return true;
    }
    return false;
  }

  bool _isCurrentMonth(int year, int month) {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }

  bool _isSelectedMonth(int year, int month) {
    return year == _selectedYear && month == _selectedMonth;
  }

  void _onMonthTap(int month) {
    setState(() {
      _selectedMonth = month;
      _selectedYear = _displayYear;
    });
  }

  void _onConfirm() {
    final result = DateTime(_selectedYear, _selectedMonth).getStartOfMonth();
    context.pop(result);
  }

  void _onCancel() {
    context.pop();
  }

  void _previousYear() {
    setState(() {
      _displayYear--;
    });
  }

  void _nextYear() {
    setState(() {
      _displayYear++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseModal(
      title: widget.helpText,
      centerTitle: true,
      showCloseButton: false,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Year navigation
          _buildYearNavigation(),
          const SizedBox(height: AppSpacing.sm),
          // Month grid
          _buildMonthGrid(),
        ],
      ),
      actions: [
        AppButton.text(text: 'Cancel', onPressed: _onCancel),
        AppButton.text(text: 'Select', onPressed: _onConfirm, boldText: true),
      ],
    );
  }

  Widget _buildYearNavigation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppIconButton(
          icon: Icons.chevron_left,
          iconColor: AppColorType.textPrimary,
          onPressed: _previousYear,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: AppText.body('$_displayYear', boldText: true),
        ),
        AppIconButton(
          icon: Icons.chevron_right,
          iconColor: AppColorType.textPrimary,
          onPressed: _nextYear,
        ),
      ],
    );
  }

  Widget _buildMonthGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.5,
        crossAxisSpacing: AppSpacing.xs,
        mainAxisSpacing: AppSpacing.xs,
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        final month = index + 1;
        final isDisabled = _isMonthDisabled(_displayYear, month);
        final isCurrent = _isCurrentMonth(_displayYear, month);
        final isSelected = _isSelectedMonth(_displayYear, month);

        return _buildMonthCell(
          month: month,
          isDisabled: isDisabled,
          isCurrent: isCurrent,
          isSelected: isSelected,
        );
      },
    );
  }

  Widget _buildMonthCell({
    required int month,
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

    return AppContainer(
      onTap: isDisabled ? null : () => _onMonthTap(month),
      customRadius: AppRadius.smallRadius,
      backgroundColor: backgroundColorType,
      showBorder: isCurrent && !isSelected,
      borderColor: isCurrent && !isSelected ? AppColorType.primary : null,
      child: Center(
        child: AppText.body(
          _monthNames[month - 1],
          boldText: isSelected,
          colorType: textColorType,
        ),
      ),
    );
  }
}
