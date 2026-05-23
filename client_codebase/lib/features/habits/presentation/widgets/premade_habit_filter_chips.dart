import 'package:flutter/material.dart';
import 'package:scope/features/habits/domain/models/premade_habit_search_enums.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class PremadeHabitFilterChips extends StatelessWidget {
  const PremadeHabitFilterChips({
    required this.selectedTypeFilter,
    required this.onTypeFilterSelected,
    required this.selectedCategory,
    required this.onCategorySelected,
    super.key,
    this.height = 35,
  });

  final PremadeHabitTypeFilter selectedTypeFilter;
  final ValueChanged<PremadeHabitTypeFilter> onTypeFilterSelected;
  final HabitCategoryType? selectedCategory;
  final ValueChanged<HabitCategoryType?> onCategorySelected;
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
          _buildHabitTypeFilter(),
          const SizedBox(height: AppSpacing.md),
          _buildCategoryFilter(),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }

  Widget _buildHabitTypeFilter() {
    return _buildFilterSection(
      label: 'Habit type',
      icon: Icons.swap_horiz_rounded,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedTypeFilter == PremadeHabitTypeFilter.all,
          onTap: () => onTypeFilterSelected(PremadeHabitTypeFilter.all),
        ),
        _FilterChipData(
          label: 'Good Habits',
          isSelected: selectedTypeFilter == PremadeHabitTypeFilter.goodHabit,
          onTap: () => onTypeFilterSelected(PremadeHabitTypeFilter.goodHabit),
        ),
        _FilterChipData(
          label: 'Bad Habits',
          isSelected: selectedTypeFilter == PremadeHabitTypeFilter.badHabit,
          onTap: () => onTypeFilterSelected(PremadeHabitTypeFilter.badHabit),
        ),
      ],
    );
  }

  Widget _buildCategoryFilter() {
    final categories = _getCategoriesForTypeFilter();

    return _buildFilterSection(
      label: 'Category',
      icon: Icons.category_rounded,
      chips: [
        _FilterChipData(
          label: 'All',
          isSelected: selectedCategory == null,
          onTap: () => onCategorySelected(null),
        ),
        ...categories.map((category) {
          return _FilterChipData(
            label: category.displayName,
            isSelected: selectedCategory == category,
            onTap: () => onCategorySelected(category),
          );
        }),
      ],
    );
  }

  List<HabitCategoryType> _getCategoriesForTypeFilter() {
    switch (selectedTypeFilter) {
      case PremadeHabitTypeFilter.all:
        return HabitCategoryType.values.toList();
      case PremadeHabitTypeFilter.goodHabit:
        return HabitCategoryTypeClassificationX.goodHabitCategories;
      case PremadeHabitTypeFilter.badHabit:
        return HabitCategoryTypeClassificationX.demonCategories;
    }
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
