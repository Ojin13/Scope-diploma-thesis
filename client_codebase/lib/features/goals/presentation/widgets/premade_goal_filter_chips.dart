import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/premade_goal_filter_enums.dart';
import 'package:scope/features/goals/presentation/extensions/goal_category_type_extensions.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class PremadeGoalFilterChips extends StatelessWidget {
  const PremadeGoalFilterChips({
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.selectedDuration,
    required this.onDurationSelected,
    super.key,
    this.height = 35,
  });

  final GoalCategoryType? selectedCategory;
  final ValueChanged<GoalCategoryType?> onCategorySelected;
  final PremadeGoalDurationFilter? selectedDuration;
  final ValueChanged<PremadeGoalDurationFilter?> onDurationSelected;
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
          _buildDurationFilter(),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return _buildFilterSection(
      label: 'Goal category',
      icon: Icons.category_rounded,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedCategory == null,
          onTap: () => onCategorySelected(null),
        ),
        ...GoalCategoryType.values.map((category) {
          return _FilterChipData(
            label: category.displayName,
            isSelected: selectedCategory == category,
            onTap: () => onCategorySelected(category),
          );
        }),
      ],
    );
  }

  Widget _buildDurationFilter() {
    return _buildFilterSection(
      label: 'Goal duration',
      icon: Icons.timer_outlined,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedDuration == null,
          onTap: () => onDurationSelected(null),
        ),
        _FilterChipData(
          label: 'Weekly',
          isSelected: selectedDuration == PremadeGoalDurationFilter.weekly,
          onTap: () => onDurationSelected(PremadeGoalDurationFilter.weekly),
        ),
        _FilterChipData(
          label: '1 Month',
          isSelected: selectedDuration == PremadeGoalDurationFilter.oneMonth,
          onTap: () => onDurationSelected(PremadeGoalDurationFilter.oneMonth),
        ),
        _FilterChipData(
          label: '2-6 Months',
          isSelected: selectedDuration == PremadeGoalDurationFilter.medium,
          onTap: () => onDurationSelected(PremadeGoalDurationFilter.medium),
        ),
        _FilterChipData(
          label: '6+ Months',
          isSelected: selectedDuration == PremadeGoalDurationFilter.long,
          onTap: () => onDurationSelected(PremadeGoalDurationFilter.long),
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
