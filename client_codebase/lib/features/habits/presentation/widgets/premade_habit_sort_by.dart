import 'package:flutter/material.dart';
import 'package:scope/features/habits/domain/models/premade_habit_search_enums.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class PremadeHabitSortBy extends StatelessWidget {
  const PremadeHabitSortBy({
    required this.sortField,
    required this.onSortFieldChanged,
    super.key,
  });

  final PremadeHabitSortField sortField;
  final void Function(PremadeHabitSortField) onSortFieldChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppIcon(icon: Icons.sort_rounded),
        const SizedBox(width: AppSpacing.sm),
        AppText.body(
          'Sort by:',
          boldText: true,
          colorType: AppColorType.textLight,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const Spacer(),
        SizedBox(
          width: 200,
          child: AppDropdownSelect<PremadeHabitSortField>(
            selectedValue: sortField,
            customBorderColor: AppColorType.secondaryDeep,
            hintText: 'Sort by',
            items: [
              SelectItem(
                value: PremadeHabitSortField.popularity,
                label: 'Popularity',
              ),
              SelectItem(
                value: PremadeHabitSortField.name,
                label: 'Name',
              ),
            ],
            onValueChanged: (value) {
              if (value != null) {
                onSortFieldChanged(value);
              }
            },
          ),
        ),
      ],
    );
  }
}
