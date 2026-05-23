import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/premade_goal_filter_enums.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class PremadeGoalSortBy extends StatelessWidget {
  const PremadeGoalSortBy({
    required this.sortField,
    required this.onSortFieldChanged,
    super.key,
  });

  final PremadeGoalSortField sortField;
  final void Function(PremadeGoalSortField) onSortFieldChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppIcon(icon: Icons.sort_rounded),
        const SizedBox(width: AppSpacing.sm),
        AppText.body(
          'Sort goal by:',
          boldText: true,
          colorType: AppColorType.textLight,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const Spacer(),
        SizedBox(
          width: 200,
          child: AppDropdownSelect<PremadeGoalSortField>(
            selectedValue: sortField,
            customBorderColor: AppColorType.secondaryDeep,
            hintText: 'Sort by',
            items: [
              SelectItem(
                value: PremadeGoalSortField.popularity,
                label: 'Popularity',
              ),
              SelectItem(
                value: PremadeGoalSortField.name,
                label: 'Name',
              ),
              SelectItem(
                value: PremadeGoalSortField.newest,
                label: 'Newest',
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
