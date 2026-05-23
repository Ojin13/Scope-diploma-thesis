import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/presentation/widgets/completion_panel/bloc/habit_completion_log_cubit.dart';
import 'package:scope/features/habits/presentation/widgets/completion_panel/habit_completion_panel.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';

class HabitCompletionButton extends StatelessWidget {
  const HabitCompletionButton({
    required this.value,
    required this.maxValue,
    required this.habitInTime,
    required this.logTime,
    super.key,
    this.allowSimpleCompletion = false,
  });

  final double value;
  final double maxValue;
  final HabitWithStatus habitInTime;
  final DateTime logTime;
  final bool allowSimpleCompletion;

  @override
  Widget build(BuildContext context) {
    final isInFuture = logTime.isTomorrowOrFurther();

    return BlocProvider(
      create: (blocContext) => getIt<HabitCompletionLogCubit>(),
      child: Builder(
        builder: (builderContext) {
          return Opacity(
            opacity: isInFuture ? 0.4 : 1.0,
            child: GestureDetector(
              onTap: () {
                if (isInFuture) {
                  return;
                }

                if (allowSimpleCompletion) {
                  // If completion goal is just 1x, complete directly
                  if (habitInTime.habit.hasSimpleCompletion()) {
                    // We need builder context, since normal context is from
                    // the parent of this widget where we don't have the BlocProvider
                    builderContext
                        .read<HabitCompletionLogCubit>()
                        .submitCompletionLog(
                          habit: habitInTime.habit,
                          logUnit: habitInTime.habit.habitUnit,
                          logValue: 1,
                          logTime: logTime.withCurrentTime(),
                        );
                  }

                  return;
                }

                // Get the cubit instance before showing modal
                final cubit = builderContext.read<HabitCompletionLogCubit>();

                // showModal creates new context so we need to wrap the modal
                // inside BlocProvider
                BottomSheetService.showBottomSheet<void>(
                  scrollableContent: true,
                  // Larger extend for past dates due to price section
                  sheetExtend: 0.55,
                  child: BlocProvider.value(
                    value: cubit,
                    child: HabitCompletionBottomPanel(
                      habitInTime: habitInTime,
                      selectedDate: logTime,
                    ),
                  ),
                );
              },
              child: AppContainer(
                backgroundColor: AppColorType.inputColor,
                padding: const EdgeInsets.all(AppSpacing.sm),
                customRadius: 100,
                width: 64,
                height: 64,
                child: AppCircularProgressBar(
                  value: value,
                  maxValue: maxValue,
                  useHpLikeColors: true,
                  badHabitVariation: habitInTime.habit.isBadHabit,
                  // For bad habits, the indicator must reflect whether a log
                  // exists on this specific day, not a today-relative count.
                  // We reuse the existing param: 0 = logged on this day (bright),
                  // 1 = not logged (dim).
                  daysSinceLastCompletion:
                      habitInTime.habit.hasCompletionOn(logTime) ? 0 : 1,
                  showCenterIcon: true,
                  centerIcon: habitInTime.habit.isBadHabit
                      ? Icons.restart_alt_rounded
                      : Icons.add_rounded,
                  centerIconForCompletion: habitInTime.habit.isBadHabit
                      ? Icons.mood_bad_rounded
                      : Icons.check_rounded,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
