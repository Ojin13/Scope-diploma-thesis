import 'package:flutter/material.dart';
import 'package:scope/features/habits/domain/models/habit_timer.dart';
import 'package:scope_design/scope_design.dart';

class HabitTimerStopwatchView extends StatelessWidget {
  const HabitTimerStopwatchView({
    required this.timer,
    required this.onPause,
    required this.onResume,
    required this.onStop,
    required this.onCancel,
    required this.habitName,
    super.key,
  });

  final StopwatchHabitTimer timer;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onStop;
  final VoidCallback onCancel;
  final String habitName;

  @override
  Widget build(BuildContext context) {
    final elapsed = timer.elapsed;
    final hours = elapsed.inHours;
    final minutes = elapsed.inMinutes.remainder(60);
    final seconds = elapsed.inSeconds.remainder(60);
    final text =
        '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';

    final isPaused = timer.isPaused;

    return Center(
      child: AppContainer(
        backgroundColor: AppColorType.containerDark,
        customRadius: AppRadius.baseRadius,
        padding: const EdgeInsets.all(AppSpacing.md),
        showBorder: true,
        borderColor: AppColorType.containerDecoration,
        useDashedBorder: true,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText.body(
              habitName,
              bigBody: true,
              boldText: true,
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppSpacing.sm),
            const Divider(endIndent: AppSpacing.md, indent: AppSpacing.md),
            const SizedBox(height: AppSpacing.md),

            AppText.heading(
              text,
              boldText: true,
              fontFamily: AppFontFamily.eightBitDragon,
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIconButton(
                  icon: isPaused
                      ? Icons.play_arrow_rounded
                      : Icons.pause_rounded,
                  iconColor: !isPaused
                      ? AppColorType.textLight
                      : AppColorType.primary,
                  size: AppSpacing.xl,
                  showBorder: true,
                  borderColor: !isPaused
                      ? AppColorType.textLight
                      : AppColorType.primary,
                  onPressed: isPaused ? onResume : onPause,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton.largePrimary(
              text: 'Save completion log',
              icon: Icons.stop_rounded,
              fullWidth: true,
              onPressed: onStop,
            ),
            const SizedBox(height: AppSpacing.xs),
            AppButton.text(
              text: 'Cancel timer',
              icon: Icons.close_rounded,
              textColor: AppColorType.textLight,
              iconColor: AppColorType.textLight,
              onPressed: onCancel,
            ),
          ],
        ),
      ),
    );
  }
}
