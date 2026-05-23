import 'package:flutter/material.dart';
import 'package:scope/features/journal/domain/models/journal_search_enums.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class JournalSortBy extends StatelessWidget {
  const JournalSortBy({
    required this.sortField,
    required this.onSortFieldChanged,
    super.key,
  });

  final JournalSortField sortField;
  final void Function(JournalSortField) onSortFieldChanged;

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
          child: AppDropdownSelect<JournalSortField>(
            selectedValue: sortField,
            customBorderColor: AppColorType.secondaryDeep,
            hintText: 'Sort by',
            items: [
              SelectItem(value: JournalSortField.date, label: 'Date'),
              SelectItem(value: JournalSortField.length, label: 'Length'),
              SelectItem(value: JournalSortField.name, label: 'Name'),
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
