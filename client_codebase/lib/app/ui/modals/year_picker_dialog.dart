import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';

// Returns Jan 1 of the selected year.
class YearPickerDialog extends StatefulWidget {
  const YearPickerDialog({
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
      modal: YearPickerDialog(
        initialDate: initialDate ?? DateTime.now(),
        helpText: helpText,
        firstDate: firstDate,
        lastDate: lastDate,
      ),
    );
  }

  @override
  State<YearPickerDialog> createState() => _YearPickerDialogState();
}

class _YearPickerDialogState extends State<YearPickerDialog> {
  late int _selectedYear;
  late int _displayDecadeStart;

  static const int _yearsPerPage = 12;

  @override
  void initState() {
    super.initState();
    _selectedYear = widget.initialDate.year;
    // Calculate the decade start (rounds down to nearest 10)
    _displayDecadeStart = (_selectedYear ~/ 10) * 10;
  }

  bool _isYearDisabled(int year) {
    if (widget.firstDate != null && year < widget.firstDate!.year) {
      return true;
    }
    if (widget.lastDate != null && year > widget.lastDate!.year) {
      return true;
    }
    return false;
  }

  bool _isCurrentYear(int year) {
    return year == DateTime.now().year;
  }

  bool _isSelectedYear(int year) {
    return year == _selectedYear;
  }

  void _onYearTap(int year) {
    setState(() {
      _selectedYear = year;
    });
  }

  void _onConfirm() {
    final result = DateTime(_selectedYear).getStartOfYear();
    context.pop(result);
  }

  void _onCancel() {
    context.pop();
  }

  void _previousDecade() {
    setState(() {
      _displayDecadeStart -= _yearsPerPage;
    });
  }

  void _nextDecade() {
    setState(() {
      _displayDecadeStart += _yearsPerPage;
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
          // Decade navigation
          _buildDecadeNavigation(),
          const SizedBox(height: AppSpacing.sm),
          // Year grid
          _buildYearGrid(),
        ],
      ),
      actions: [
        AppButton.text(text: 'Cancel', onPressed: _onCancel),
        AppButton.text(text: 'Select', onPressed: _onConfirm, boldText: true),
      ],
    );
  }

  Widget _buildDecadeNavigation() {
    final endYear = _displayDecadeStart + _yearsPerPage - 1;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppIconButton(
          icon: Icons.chevron_left,
          iconColor: AppColorType.textPrimary,
          onPressed: _previousDecade,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: AppText.body(
            '$_displayDecadeStart - $endYear',
            boldText: true,
          ),
        ),
        AppIconButton(
          icon: Icons.chevron_right,
          iconColor: AppColorType.textPrimary,
          onPressed: _nextDecade,
        ),
      ],
    );
  }

  Widget _buildYearGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.5,
        crossAxisSpacing: AppSpacing.xs,
        mainAxisSpacing: AppSpacing.xs,
      ),
      itemCount: _yearsPerPage,
      itemBuilder: (context, index) {
        final year = _displayDecadeStart + index;
        final isDisabled = _isYearDisabled(year);
        final isCurrent = _isCurrentYear(year);
        final isSelected = _isSelectedYear(year);

        return _buildYearCell(
          year: year,
          isDisabled: isDisabled,
          isCurrent: isCurrent,
          isSelected: isSelected,
        );
      },
    );
  }

  Widget _buildYearCell({
    required int year,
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
      onTap: isDisabled ? null : () => _onYearTap(year),
      customRadius: AppRadius.smallRadius,
      backgroundColor: backgroundColorType,
      showBorder: isCurrent && !isSelected,
      borderColor: isCurrent && !isSelected ? AppColorType.primary : null,
      child: Center(
        child: AppText.body(
          '$year',
          boldText: isSelected,
          colorType: textColorType,
        ),
      ),
    );
  }
}
