import 'package:flutter/material.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/presentation/widgets/habit_completion_button.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class CompletionButtonDetail extends StatelessWidget {
  const CompletionButtonDetail({
    required this.habitInTime,
    required this.logTime,
    super.key,
  });

  final HabitWithStatus habitInTime;
  final DateTime logTime;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        HabitCompletionButton(
          logTime: logTime,
          habitInTime: habitInTime,
          value: habitInTime.habitStatus.currentCompletionsInInterval,
          maxValue: habitInTime.habit.getCurrentInterval()?.completionGoal ?? 1,
        ),

        if (!habitInTime.habit.isBadHabit) ...[
          const SizedBox(height: 6),
          _buildProgressionTextSection(),
        ],
      ],
    );
  }

  Widget _buildProgressionTextSection() {
    // Don't show progression text if goal is simple completion (1x)
    if (!habitInTime.habit.hasSimpleCompletion()) {
      return Opacity(
        opacity: logTime.isTomorrowOrFurther() ? 0.3 : 1.0,
        child: SizedBox(
          width: 64,
          child: AppText.small(
            habitInTime.getProgressionText(),
            textAlign: TextAlign.center,
            boldText: true,
            colorType: AppColorType.textLight,
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
