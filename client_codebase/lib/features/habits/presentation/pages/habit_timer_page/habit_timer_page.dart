import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/duration_picker_service.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/adventure_board/domain/services/daily_quest_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_timer.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_bloc.dart';
import 'package:scope/features/habits/presentation/global_bloc/habit_timer/habit_timer_bloc.dart';
import 'package:scope/features/habits/presentation/pages/habit_timer_page/widgets/habit_timer_countdown_view.dart';
import 'package:scope/features/habits/presentation/pages/habit_timer_page/widgets/habit_timer_mode_picker.dart';
import 'package:scope/features/habits/presentation/pages/habit_timer_page/widgets/habit_timer_stopwatch_view.dart';
import 'package:scope_design/scope_design.dart';

class HabitTimerPage extends StatefulWidget {
  const HabitTimerPage({required this.habitId, super.key});

  final String habitId;

  @override
  State<HabitTimerPage> createState() => _HabitTimerPageState();
}

class _HabitTimerPageState extends State<HabitTimerPage> {
  Timer? _ticker;

  static const String _backgroundImagePath =
      '${questImageBasePath}farm_quest.png';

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

  Habit? _findHabit(BuildContext context) {
    final habits = context.read<HabitBloc>().state.habits;
    for (final h in habits) {
      if (h.id == widget.habitId) return h;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitTimerBloc, HabitTimerBlocState>(
      builder: (context, state) {
        final timer = state.timerFor(widget.habitId);
        final habit = _findHabit(context);
        final isCountdown = timer is CountdownHabitTimer;

        return PageRoot(
          includePadding: false,
          transparentAppBar: true,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(_backgroundImagePath, fit: BoxFit.cover),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Theme.of(
                            context,
                          )
                          .extension<AppColors>()!
                          .getColor(AppColorType.black)
                          .withValues(alpha: isCountdown ? 0.4 : 0.9),
                      Theme.of(
                            context,
                          )
                          .extension<AppColors>()!
                          .getColor(AppColorType.black)
                          .withValues(alpha: isCountdown ? 0.6 : 0.9),
                      Theme.of(
                            context,
                          )
                          .extension<AppColors>()!
                          .getColor(AppColorType.black)
                          .withValues(alpha: isCountdown ? 0.85 : 0.9),
                    ],
                  ),
                ),
              ),
              SafeArea(
                bottom: !isCountdown,
                child: isCountdown
                    ? _buildBody(context, timer, habit)
                    : Padding(
                        padding: const EdgeInsets.all(AppSpacing.mdx),
                        child: _buildBody(context, timer, habit),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, HabitTimer? timer, Habit? habit) {
    if (habit == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (timer is StopwatchHabitTimer) {
      return HabitTimerStopwatchView(
        habitName: habit.name,
        timer: timer,
        onPause: () => context.read<HabitTimerBloc>().add(
          HabitTimerBlocEvent.stopwatchPaused(habitId: habit.id),
        ),
        onResume: () => context.read<HabitTimerBloc>().add(
          HabitTimerBlocEvent.stopwatchResumed(habitId: habit.id),
        ),
        onStop: () => _onStop(context, habit),
        onCancel: () => _onCancelTimer(context, habit.id),
      );
    }

    if (timer is CountdownHabitTimer) {
      return HabitTimerCountdownView(
        timer: timer,
        habitName: habit.name,
        onStartBattle: () => _onStartBattleAndLog(context, habit),
        onCancel: () => _onCancelTimer(context, habit.id),
      );
    }

    return HabitTimerModePicker(
      onStopwatch: () {
        context.read<HabitTimerBloc>().add(
          HabitTimerBlocEvent.stopwatchStarted(habitId: habit.id),
        );
      },
      onCountdown: () => _onPickCountdown(context, habit.id),
    );
  }

  Future<void> _onStop(BuildContext context, Habit habit) async {
    final timerBloc = context.read<HabitTimerBloc>();

    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Save timer log?',
        content: AppText.body(
          'This will create a completion log with the tracked time.',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () => context.pop(false),
          ),
          AppButton.text(
            text: 'Save log',
            boldText: true,
            onPressed: () => context.pop(true),
          ),
        ],
      ),
    );

    if (!(confirmed ?? false)) return;

    timerBloc.add(HabitTimerBlocEvent.timerLoggedAndCleared(habit: habit));
    if (context.mounted) context.pop();
  }

  Future<void> _onPickCountdown(BuildContext context, String habitId) async {
    final timerBloc = context.read<HabitTimerBloc>();
    final duration = await DurationPickerService.pickDuration(context);
    if (duration == null || duration.inSeconds <= 0) return;
    timerBloc.add(
      HabitTimerBlocEvent.countdownStarted(
        habitId: habitId,
        duration: duration,
      ),
    );
  }

  Future<void> _onCancelTimer(BuildContext context, String habitId) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Cancel timer?',
        content: AppText.body(
          'Your progress will be lost and nothing will be logged.',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(
            text: 'Keep going',
            onPressed: () => context.pop(false),
          ),
          AppButton.text(
            text: 'Cancel timer',
            boldText: true,
            onPressed: () => context.pop(true),
          ),
        ],
      ),
    );

    if ((confirmed ?? false) && context.mounted) {
      context.read<HabitTimerBloc>().add(
        HabitTimerBlocEvent.timerCancelled(habitId: habitId),
      );
      if (context.mounted) context.pop();
    }
  }

  void _onStartBattleAndLog(BuildContext context, Habit habit) {
    // Time is committed the moment the user taps Start Battle. Logging on
    // the way in lets us replace the timer page entirely, so popping from
    // the battle returns to whatever was below the timer in the stack.
    context.read<HabitTimerBloc>().add(
      HabitTimerBlocEvent.timerLoggedAndCleared(habit: habit),
    );
    HabitTimerBattleRoute(habitId: habit.id).pushReplacement(context);
  }
}
