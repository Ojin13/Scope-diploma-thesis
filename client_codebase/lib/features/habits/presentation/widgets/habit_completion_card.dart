import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/presentation/pages/habit_detail_page/bloc/habit_detail_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/completion_button_detail.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitCompletionCard extends StatelessWidget {
  const HabitCompletionCard({required this.state, super.key});
  final HabitDetailBlocState state;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.containerDark,
      padding: const EdgeInsets.all(AppSpacing.smx),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: _buildCompletionCardControls(state, context)),
          CompletionButtonDetail(
            habitInTime: state.habitForDate!,
            logTime: state.selectedDate,
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionCardControls(
    HabitDetailBlocState state,
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          state.habitForDate?.habit.isBadHabit ?? false
              ? 'Abstinence violations'
              : 'Completion progress',
          colorType: state.habitForDate?.habit.isBadHabit ?? false
              ? AppColorType.ternaryDeep
              : AppColorType.primary,
        ),

        const SizedBox(height: AppSpacing.xs),

        AppText.body(
          state.selectedDate.toReadableDateWithDay(),
          boldText: true,
        ),

        const SizedBox(height: AppSpacing.xxs),

        if (!state.habitForDate!.habit.isBadHabit) ...[
          AppText.medium(
            'Goal: ${state.habitForDate?.getGoalTextForDate(state.selectedDate)}',
            boldText: true,
            colorType: AppColorType.textLight,
          ),
        ] else ...[
          AppText.medium(
            '${state.habitForDate?.habit.getDaysSinceLastCompletion().clamp(0, double.infinity)} day${(state.habitForDate?.habit.getDaysSinceLastCompletion() ?? 0) > 1 ? 's' : ''} free',
            boldText: true,
            colorType: AppColorType.textLight,
          ),
        ],

        const SizedBox(height: AppSpacing.sm),

        _buildDateControlButtons(context),
      ],
    );
  }

  Widget _buildDateControlButtons(BuildContext context) {
    return Row(
      children: [
        AppButton.smallPrimary(
          text: 'Prev',
          smallText: true,
          disabled: state.existsOnPrevDay == null || !state.existsOnPrevDay!,
          icon: Icons.chevron_left_rounded,
          onPressed: () {
            context.read<HabitDetailBloc>().add(
              HabitDetailBlocEvent.navigateToPreviousActiveDay(
                state.habitForDate!.habit.id,
              ),
            );
          },
        ),

        const SizedBox(width: AppSpacing.sm),

        AppButton.smallPrimary(
          text: 'Next',
          smallText: true,
          disabled: state.existsOnNextDay == null || !state.existsOnNextDay!,
          icon: Icons.chevron_right_rounded,
          iconOnRight: true,
          onPressed: () {
            context.read<HabitDetailBloc>().add(
              HabitDetailBlocEvent.navigateToNextActiveDay(
                state.habitForDate!.habit.id,
              ),
            );
          },
        ),
      ],
    );
  }
}
