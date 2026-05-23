import 'package:flutter/material.dart';
import 'package:scope/features/journal/domain/models/journal_search_enums.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class JournalFilterChips extends StatelessWidget {
  const JournalFilterChips({
    required this.selectedPeriodType,
    required this.onPeriodTypeSelected,
    required this.selectedEntryType,
    required this.onEntryTypeSelected,
    required this.selectedGoalFilter,
    required this.onGoalFilterSelected,
    super.key,
    this.height = 35,
  });

  final TimePeriodType? selectedPeriodType;
  final ValueChanged<TimePeriodType?> onPeriodTypeSelected;
  final JournalEntryTypeFilter selectedEntryType;
  final ValueChanged<JournalEntryTypeFilter> onEntryTypeSelected;
  final JournalGoalFilter selectedGoalFilter;
  final ValueChanged<JournalGoalFilter> onGoalFilterSelected;
  final double height;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      showBorder: true,
      borderWidth: 1,
      largeRadius: true,
      backgroundColor: AppColorType.inputColor,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.smx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCategoryFilter(),
          const SizedBox(height: AppSpacing.md),
          _buildEntryTypeFilter(),
          const SizedBox(height: AppSpacing.md),
          _buildGoalFilter(),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return _buildFilterSection(
      label: 'Category',
      icon: Icons.calendar_month_rounded,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedPeriodType == null,
          onTap: () => onPeriodTypeSelected(null),
        ),
        ...TimePeriodType.values.map((type) {
          return _FilterChipData(
            label: _getTimePeriodLabel(type),
            isSelected: selectedPeriodType == type,
            onTap: () => onPeriodTypeSelected(type),
          );
        }),
      ],
    );
  }

  Widget _buildEntryTypeFilter() {
    return _buildFilterSection(
      label: 'Entry type',
      icon: Icons.edit_note_rounded,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedEntryType == JournalEntryTypeFilter.all,
          onTap: () => onEntryTypeSelected(JournalEntryTypeFilter.all),
        ),
        _FilterChipData(
          label: 'Free Write',
          isSelected: selectedEntryType == JournalEntryTypeFilter.freeWrite,
          onTap: () => onEntryTypeSelected(JournalEntryTypeFilter.freeWrite),
        ),
        _FilterChipData(
          label: 'Guided',
          isSelected: selectedEntryType == JournalEntryTypeFilter.guided,
          onTap: () => onEntryTypeSelected(JournalEntryTypeFilter.guided),
        ),
        _FilterChipData(
          label: 'Plan',
          isSelected: selectedEntryType == JournalEntryTypeFilter.plan,
          onTap: () => onEntryTypeSelected(JournalEntryTypeFilter.plan),
        ),
        _FilterChipData(
          label: 'Retrospection',
          isSelected: selectedEntryType == JournalEntryTypeFilter.retrospection,
          onTap: () =>
              onEntryTypeSelected(JournalEntryTypeFilter.retrospection),
        ),
      ],
    );
  }

  Widget _buildGoalFilter() {
    return _buildFilterSection(
      label: 'Goal',
      icon: Icons.flag_rounded,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedGoalFilter == JournalGoalFilter.all,
          onTap: () => onGoalFilterSelected(JournalGoalFilter.all),
        ),
        _FilterChipData(
          label: 'Linked to Goal',
          isSelected: selectedGoalFilter == JournalGoalFilter.linkedToGoal,
          onTap: () => onGoalFilterSelected(JournalGoalFilter.linkedToGoal),
        ),
        _FilterChipData(
          label: 'Not Linked',
          isSelected: selectedGoalFilter == JournalGoalFilter.notLinked,
          onTap: () => onGoalFilterSelected(JournalGoalFilter.notLinked),
        ),
      ],
    );
  }

  Widget _buildFilterSection({
    required String label,
    required IconData icon,
    required List<_FilterChipData> chips,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.smx),
          child: _buildSectionLabel(label, icon),
        ),
        FadingEdge(
          fadeFraction: 0.04,
          child: SizedBox(
            height: height,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.smx),
              children: [
                ...chips.asMap().entries.map((entry) {
                  final index = entry.key;
                  final chip = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index < chips.length - 1 ? AppSpacing.sm : 0,
                    ),
                    child: _buildChip(
                      label: chip.label,
                      isSelected: chip.isSelected,
                      onTap: chip.onTap,
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionLabel(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          AppIcon(icon: icon, color: AppColorType.primary),
          const SizedBox(width: AppSpacing.xs),
          AppText.medium(
            label,
            colorType: AppColorType.textLight,
            boldText: true,
          ),
        ],
      ),
    );
  }

  Widget _buildChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return AppContainer(
      onTap: onTap,
      backgroundColor: isSelected
          ? AppColorType.primaryTransparent
          : AppColorType.containerDark,
      showBorder: true,
      borderColor: isSelected
          ? AppColorType.primary
          : AppColorType.containerDecoration,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Center(
        child: AppText.medium(
          label,
          colorType: isSelected
              ? AppColorType.textPrimary
              : AppColorType.textLight,
        ),
      ),
    );
  }

  String _getTimePeriodLabel(TimePeriodType type) {
    switch (type) {
      case TimePeriodType.day:
        return 'Daily';
      case TimePeriodType.week:
        return 'Weekly';
      case TimePeriodType.month:
        return 'Monthly';
      case TimePeriodType.year:
        return 'Yearly';
    }
  }
}

class _FilterChipData {
  const _FilterChipData({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
}
