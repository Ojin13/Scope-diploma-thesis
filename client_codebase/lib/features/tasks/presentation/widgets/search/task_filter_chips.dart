import 'package:flutter/material.dart';
import 'package:scope/features/tasks/domain/models/task_search_enums.dart';
import 'package:scope/features/tasks/presentation/extensions/difficulty_display_extensions.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class TaskFilterChips extends StatelessWidget {
  const TaskFilterChips({
    required this.selectedPriority,
    required this.onPrioritySelected,
    required this.selectedCompletion,
    required this.onCompletionSelected,
    required this.selectedTimePeriod,
    required this.onTimePeriodSelected,
    required this.selectedDifficulty,
    required this.onDifficultySelected,
    super.key,
    this.height = 35,
  });

  final TaskPriorityType? selectedPriority;
  final ValueChanged<TaskPriorityType?> onPrioritySelected;
  final TaskCompletionFilter selectedCompletion;
  final ValueChanged<TaskCompletionFilter> onCompletionSelected;
  final TimePeriodType? selectedTimePeriod;
  final ValueChanged<TimePeriodType?> onTimePeriodSelected;
  final int? selectedDifficulty;
  final ValueChanged<int?> onDifficultySelected;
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
          _buildStatusFilter(),
          const SizedBox(height: AppSpacing.md),

          _buildPriorityFilter(),
          const SizedBox(height: AppSpacing.md),

          _buildDifficultyFilter(),
          const SizedBox(height: AppSpacing.md),

          _buildTimePeriodFilter(),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }

  Widget _buildTimePeriodFilter() {
    return _buildFilterSection(
      label: 'Task time period',
      icon: Icons.calendar_month_rounded,

      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedTimePeriod == null,
          onTap: () => onTimePeriodSelected(null),
        ),
        ...TimePeriodType.values.map((type) {
          return _FilterChipData(
            label: _getTimePeriodLabel(type),
            isSelected: selectedTimePeriod == type,
            onTap: () => onTimePeriodSelected(type),
          );
        }),
      ],
    );
  }

  Widget _buildDifficultyFilter() {
    return _buildFilterSection(
      label: 'Difficulty',
      icon: Icons.bar_chart,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedDifficulty == null,
          onTap: () => onDifficultySelected(null),
        ),
        ...[1, 2, 3, 4].map((difficulty) {
          return _FilterChipData(
            label: difficulty.difficultyLabel,
            isSelected: selectedDifficulty == difficulty,
            onTap: () => onDifficultySelected(difficulty),
          );
        }),
      ],
    );
  }

  Widget _buildStatusFilter() {
    return _buildFilterSection(
      label: 'Status',
      icon: Icons.checklist_rounded,
      chips: TaskCompletionFilter.values.map((filter) {
        return _FilterChipData(
          label: _getCompletionLabel(filter),
          isSelected: selectedCompletion == filter,
          onTap: () => onCompletionSelected(filter),
        );
      }).toList(),
    );
  }

  Widget _buildPriorityFilter() {
    return _buildFilterSection(
      label: 'Priority',
      icon: Icons.flag,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedPriority == null,
          onTap: () => onPrioritySelected(null),
        ),
        ...TaskPriorityType.values.map((priority) {
          return _FilterChipData(
            label: priority.displayName,
            isSelected: selectedPriority == priority,
            onTap: () => onPrioritySelected(priority),
          );
        }),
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

  String _getCompletionLabel(TaskCompletionFilter filter) {
    switch (filter) {
      case TaskCompletionFilter.all:
        return 'All';
      case TaskCompletionFilter.completed:
        return 'Completed';
      case TaskCompletionFilter.incomplete:
        return 'Incomplete';
      case TaskCompletionFilter.missed:
        return 'Missed';
    }
  }

  String _getTimePeriodLabel(TimePeriodType type) {
    switch (type) {
      case TimePeriodType.day:
        return 'Day';
      case TimePeriodType.week:
        return 'Week';
      case TimePeriodType.month:
        return 'Month';
      case TimePeriodType.year:
        return 'Year';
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
