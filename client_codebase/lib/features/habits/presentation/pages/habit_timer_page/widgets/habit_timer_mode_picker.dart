import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class HabitTimerModePicker extends StatelessWidget {
  const HabitTimerModePicker({
    required this.onStopwatch,
    required this.onCountdown,
    super.key,
  });

  final VoidCallback onStopwatch;
  final VoidCallback onCountdown;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppContainer(
        customRadius: AppRadius.baseRadius,
        backgroundColor: AppColorType.containerDark,
        showBorder: true,
        borderColor: AppColorType.containerDecoration,
        useDashedBorder: true,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText.title(
              'Timer mode',
              boldText: true,
              textAlign: TextAlign.center,
              fontFamily: AppFontFamily.eightBitDragon,
            ),
            const SizedBox(height: AppSpacing.md),
            _ModeCard(
              icon: Icons.timer_outlined,
              title: 'Stopwatch',
              description:
                  'Start now, stop whenever - the elapsed time is logged.',
              onTap: onStopwatch,
            ),
            const SizedBox(height: AppSpacing.smx),
            _ModeCard(
              icon: Icons.hourglass_bottom_rounded,
              title: 'Countdown',
              description:
                  'Pick a duration and commit. When it ends, fight a monster.',
              onTap: onCountdown,
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      backgroundColor: AppColorType.inputColor,
      child: Row(
        children: [
          AppIcon(
            icon: icon,
            color: AppColorType.primary,
            size: AppSpacing.xl,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.medium(title, boldText: true),
                const SizedBox(height: AppSpacing.xs),
                AppText.small(
                  description,
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.mdx),
          const AppIcon(
            icon: Icons.chevron_right,
            color: AppColorType.textLight,
          ),
        ],
      ),
    );
  }
}
