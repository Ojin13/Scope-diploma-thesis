import 'package:flutter/material.dart';
import 'package:scope/app/services/date_namer_service.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/soldiers/domain/services/soldier_class_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/dropdowns/app_dropdown.dart';
import 'package:scope_design/widgets/panels/app_container_divided.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitMetadataCard extends StatelessWidget {
  const HabitMetadataCard({required this.habitInTime, super.key});
  final HabitWithStatus habitInTime;

  @override
  Widget build(BuildContext context) {
    final badHabit = habitInTime.habit.isBadHabit;

    return AppDropdown(
      dropdownTitle: 'Habit Metadata',
      bigTitle: true,
      children: [
        AppContainerDivided(
          showDividers: false,
          compact: true,
          items: [
            if (!badHabit) ...[_buildItem('💪 Habit Level', 'Level 5')],
            _buildItem(
              '✨ Habit Category',
              habitInTime.habit.categoryType.displayName,
            ),
            if (badHabit) ...[
              _buildItem(
                '️️⚔️ Demon Class',
                '${habitInTime.habit.categoryType.displayName} Demon',
              ),
            ] else ...[
              _buildItem(
                '⚔️ Companion Class',
                '${SoldierClassService.getName(habitInTime.habit.categoryType.soldierClass)} Class',
              ),
            ],

            if (!badHabit) ...[
              _buildItem(
                '🎯 Goal interval',
                DateNamerService.constructGoalIntervalText(
                  habitInTime.habit.getCurrentInterval()!.goalIntervalType,
                ),
              ),
              _buildItem('🔁 Habit repetition', _formatRepetition()),
            ],
            _buildItem(
              '🗓️ Start date',
              habitInTime.habit.startDate.toReadableDate(),
            ),

            if (habitInTime.habit.endDate != null) ...[
              _buildItem('🎬 End date', _formatEndDate()),
            ],
          ],
        ),
      ],
    );
  }

  String _formatRepetition() {
    final interval = habitInTime.habit.getCurrentInterval();
    if (interval == null) {
      return 'No interval';
    }
    return DateNamerService.constructSelectedIntervalTextFromString(
      interval.showHabitIntervalType,
      interval.showHabitOnDays,
      shortMode: true,
    );
  }

  String _formatEndDate() {
    final endDate = habitInTime.habit.endDate;
    if (endDate == null) {
      return 'No end date';
    }
    return endDate.toReadableDate();
  }

  Widget _buildItem(String title, String value) {
    return Container(
      constraints: const BoxConstraints(minHeight: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.xs),
            child: AppText.body(title, maxLines: 1),
          ),
          const SizedBox(width: AppSpacing.md),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.xs),
              child: AppText.body(
                value,
                colorType: AppColorType.textLight,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
