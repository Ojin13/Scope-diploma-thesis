import 'package:flutter/material.dart';
import 'package:scope/features/adventure_board/presentation/widgets/timer_progress_bar.dart';
import 'package:scope/features/habits/domain/models/habit_timer.dart';
import 'package:scope_design/scope_design.dart';

// Mirrors AdventureJourneyView's bottom panel layout. Lives on top of the
// page background; only renders the panel itself.
class HabitTimerCountdownView extends StatelessWidget {
  const HabitTimerCountdownView({
    required this.timer,
    required this.habitName,
    required this.onStartBattle,
    required this.onCancel,
    super.key,
  });

  final CountdownHabitTimer timer;
  final String habitName;
  final VoidCallback onStartBattle;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final endTimeUtc = timer.startedAtUtc.add(timer.duration);
    final isReady = timer.isFinishedCountdown;

    return Column(
      children: [
        const Spacer(),
        AppContainer(
          largeRadius: true,
          roundBR: false,
          roundBL: false,
          backgroundOpacity: 0.5,
          backgroundColor: AppColorType.backgroundColor,
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.sm),
              AppText.title(
                habitName,
                textAlign: TextAlign.left,
                boldText: true,
                fontFamily: AppFontFamily.eightBitDragon,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppText.small(
                isReady
                    ? 'The timer is up. Step into the fight when you are ready.'
                    : 'Stay focused. The fight begins when the timer hits zero.',
                colorType: AppColorType.textLight,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.sm),
              TimerProgressBar(
                endTimeUtc: endTimeUtc,
                totalDuration: timer.duration,
                finishedLabel: 'Ready to fight',
              ),
              const SizedBox(height: AppSpacing.sm),
              if (isReady)
                AppButton.largePrimary(
                  text: 'Start Battle',
                  icon: Icons.play_arrow_rounded,
                  fullWidth: true,
                  onPressed: onStartBattle,
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppButton.text(
                    text: 'Cancel timer',
                    icon: Icons.close_rounded,
                    smallText: true,
                    iconColor: AppColorType.textLight,
                    textColor: AppColorType.textLight,
                    onPressed: onCancel,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
