import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/habits/domain/models/habit_timer.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_timer/habit_timer_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// Live timer indicator. Renders nothing when the habit has no active timer.
class HabitTimerPill extends StatefulWidget {
  const HabitTimerPill({
    required this.habitId,
    this.customBackgroundColor = AppColorType.inputColor,
    super.key,
  }) : textOnly = false;

  // Pure text variant for compact spaces (e.g. inside habit card metadata).
  // Renders as an icon + "Running timer:  HH:MM:SS" line, no container.
  const HabitTimerPill.text({required this.habitId, super.key})
    : textOnly = true,
      customBackgroundColor = null;

  final String habitId;
  final AppColorType? customBackgroundColor;
  final bool textOnly;

  @override
  State<HabitTimerPill> createState() => _HabitTimerPillState();
}

class _HabitTimerPillState extends State<HabitTimerPill> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String _format(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:'
          '${m.toString().padLeft(2, '0')}:'
          '${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:'
        '${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HabitTimerBloc, HabitTimerBlocState, HabitTimer?>(
      selector: (state) => state.timerFor(widget.habitId),
      builder: (context, timer) {
        if (timer == null) return const SizedBox.shrink();

        final isCountdown = timer is CountdownHabitTimer;
        final value = isCountdown ? timer.remaining : timer.elapsed;
        final label = isCountdown ? 'Running Countdown' : 'Running Stopwatch';

        if (widget.textOnly) {
          return _buildTextRow(value);
        }

        return AppContainer(
          onTap: () {
            HabitTimerRoute(habitId: widget.habitId).push<void>(context);
          },
          margin: const EdgeInsets.only(bottom: AppSpacing.smx),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          backgroundColor: widget.customBackgroundColor,
          child: Row(
            children: [
              AppIcon(
                icon: isCountdown
                    ? Icons.hourglass_bottom_rounded
                    : Icons.timer_outlined,
                color: AppColorType.primary,
                size: AppSpacing.md,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.medium(label, boldText: true),
              const Spacer(),
              AppText.medium(
                _format(value),
                boldText: true,
                fontFamily: AppFontFamily.eightBitDragon,
              ),
              const SizedBox(width: AppSpacing.xs),
              const AppIcon(
                icon: Icons.chevron_right,
                color: AppColorType.textLight,
                size: AppSpacing.md,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTextRow(Duration value) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => HabitTimerRoute(habitId: widget.habitId).push<void>(context),
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.sm),
        child: Row(
          children: [
            const AppIcon(
              icon: Icons.timer,
              size: 18,
              color: AppColorType.textLight,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppText.medium(
              'Running timer:  ${_format(value)}',
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.fade,
              colorType: AppColorType.textLight,
            ),
          ],
        ),
      ),
    );
  }
}
