import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

// Reused by adventure quest journey view and by the habit timer countdown.
class TimerProgressBar extends StatelessWidget {
  const TimerProgressBar({
    required this.endTimeUtc,
    required this.totalDuration,
    this.finishedLabel = 'Done',
    super.key,
  });

  final DateTime endTimeUtc;
  final Duration totalDuration;
  final String finishedLabel;

  @override
  Widget build(BuildContext context) {
    final totalSeconds = totalDuration.inSeconds;
    final remaining = endTimeUtc.difference(DateTime.now().toUtc());
    final remainingSeconds = remaining.isNegative ? 0 : remaining.inSeconds;
    final elapsedSeconds = totalSeconds - remainingSeconds;

    final hours = remaining.inHours;
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);
    final timeString =
        '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';

    return AppProgressBar(
      value: elapsedSeconds.toDouble(),
      maxValue: totalSeconds.toDouble(),
      height: AppSpacing.lg + AppSpacing.xs,
      centerLabel: true,
      customLabel: AppText.body(
        remainingSeconds > 0 ? timeString : finishedLabel,
        colorType: AppColorType.white,
        boldText: true,
        noPadding: true,
      ),
      showProgressDividers: false,
      animationDuration: Duration.zero,
      backgroundColor: AppColorType.black,
      foregroundColor: AppColorType.error,
    );
  }
}
