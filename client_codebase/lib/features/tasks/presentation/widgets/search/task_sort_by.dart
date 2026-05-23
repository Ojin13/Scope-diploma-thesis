import 'package:flutter/material.dart';
import 'package:scope/features/tasks/domain/models/task_search_enums.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class TaskSortBy extends StatelessWidget {
  const TaskSortBy({
    required this.sortField,
    required this.onSortFieldChanged,
    super.key,
  });

  final TaskSortField sortField;
  final void Function(TaskSortField) onSortFieldChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppIcon(icon: Icons.sort_rounded),
        const SizedBox(width: AppSpacing.sm),
        AppText.body(
          'Sort task by:',
          boldText: true,
          colorType: AppColorType.textLight,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const Spacer(),
        SizedBox(
          width: 200,
          child: AppDropdownSelect<TaskSortField>(
            selectedValue: sortField,
            customBorderColor: AppColorType.secondaryDeep,
            hintText: 'Sort by',
            items: [
              SelectItem(value: TaskSortField.difficulty, label: 'Difficulty'),
              SelectItem(value: TaskSortField.priority, label: 'Priority'),
              SelectItem(value: TaskSortField.deadline, label: 'Deadline'),
              SelectItem(value: TaskSortField.newest, label: 'Newest'),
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
