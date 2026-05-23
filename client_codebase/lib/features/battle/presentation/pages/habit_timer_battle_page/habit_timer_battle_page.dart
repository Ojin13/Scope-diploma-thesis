import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/presentation/pages/habit_timer_battle_page/bloc/habit_timer_battle_bloc.dart';
import 'package:scope/features/battle/presentation/widgets/battle_background.dart';
import 'package:scope/features/battle/presentation/widgets/boss_phase_display.dart';
import 'package:scope_design/scope_design.dart';

class HabitTimerBattlePage extends StatelessWidget {
  const HabitTimerBattlePage({required this.habitId, super.key});

  final String habitId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<HabitTimerBattleBloc>()
            ..add(HabitTimerBattleBlocEvent.started(habitId: habitId)),
      child: const _HabitTimerBattleContent(),
    );
  }
}

class _HabitTimerBattleContent extends StatelessWidget {
  const _HabitTimerBattleContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitTimerBattleBloc, HabitTimerBattleBlocState>(
      builder: (context, state) {
        final showBonus =
            state.phase == HabitTimerBattleBlocPhase.result &&
            state.outcome?.result == BattleResult.victory &&
            state.bonusXp > 0;

        return PopScope(
          canPop: false,
          child: Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                const BattleBackground(
                  imagePath: 'lib/app/assets/images/quests/farm_quest.png',
                ),
                SafeArea(child: _buildBody(context, state)),
                if (showBonus)
                  Positioned(
                    left: AppSpacing.lg,
                    right: AppSpacing.lg,
                    top: MediaQuery.paddingOf(context).top + 56,
                    child: _BonusXpBanner(bonusXp: state.bonusXp),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, HabitTimerBattleBlocState state) {
    return switch (state.phase) {
      HabitTimerBattleBlocPhase.loading => const Center(
        child: AppLoader(loadingMessage: 'Preparing the fight...'),
      ),
      HabitTimerBattleBlocPhase.error => Center(
        child: TryAgainPlaceholder(
          message: state.errorMessage ?? 'Failed to set up the fight.',
          onTryAgain: () => context.pop(false),
        ),
      ),
      HabitTimerBattleBlocPhase.ready ||
      HabitTimerBattleBlocPhase.animating ||
      HabitTimerBattleBlocPhase.result => BossPhaseDisplay(
        avatarUnit: state.playerUnit,
        bossUnit: state.enemyUnit,
        animationQueue: state.animationQueue,
        outcome: state.outcome,
        transitionLabel: 'Habit Showdown!',
        onBossPhaseStart: () {
          context.read<HabitTimerBattleBloc>().add(
            const HabitTimerBattleBlocEvent.fightStarted(),
          );
        },
        onAnimationComplete: () {
          context.read<HabitTimerBattleBloc>().add(
            const HabitTimerBattleBlocEvent.animationCompleted(),
          );
        },
        onContinue: () {
          final isVictory = state.outcome?.result == BattleResult.victory;
          context.pop(isVictory);
        },
      ),
    };
  }
}

class _BonusXpBanner extends StatelessWidget {
  const _BonusXpBanner({required this.bonusXp});

  final int bonusXp;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.containerDark,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText.medium(
            'Habit earned extra',
            colorType: AppColorType.textLight,
            boldText: true,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppText.medium(
            '+$bonusXp EXP',
            boldText: true,
            colorType: AppColorType.ternary,
          ),
        ],
      ),
    );
  }
}
