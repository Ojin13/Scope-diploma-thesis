import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/presentation/pages/pvp_battle_page/bloc/pvp_battle_bloc.dart';
import 'package:scope/features/battle/presentation/widgets/arena_encounter_intro.dart';
import 'package:scope/features/battle/presentation/widgets/battle_background.dart';
import 'package:scope/features/battle/presentation/widgets/boss_phase_display.dart';
import 'package:scope/features/battle/presentation/widgets/pvp_victory_result_screen.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_design/scope_design.dart';

class PvpBattlePage extends StatelessWidget {
  const PvpBattlePage({
    required this.opponent,
    this.isArenaFight = false,
    super.key,
  });

  final UserEquipmentProfile opponent;
  final bool isArenaFight;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PvpBattleBloc>()
        ..add(
          PvpBattleBlocEvent.started(
            opponent: opponent,
            isArenaFight: isArenaFight,
          ),
        ),
      child: _PvpBattleContent(opponent: opponent),
    );
  }
}

class _PvpBattleContent extends StatelessWidget {
  const _PvpBattleContent({required this.opponent});

  final UserEquipmentProfile opponent;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PvpBattleBloc, PvpBattleBlocState>(
      builder: (context, state) {
        return PopScope(
          canPop: false,
          child: Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                const BattleBackground(
                  imagePath: 'lib/app/assets/images/arena/arena_background.png',
                ),
                SafeArea(child: _buildBody(context, state)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, PvpBattleBlocState state) {
    return switch (state.phase) {
      PvpBattleBlocPhase.loading => const Center(
        child: AppLoader(loadingMessage: 'Preparing arena...'),
      ),
      PvpBattleBlocPhase.error => Center(
        child: TryAgainPlaceholder(
          message: 'Failed to set up the fight.',
          onTryAgain: () {
            context.read<PvpBattleBloc>().add(
              PvpBattleBlocEvent.started(opponent: opponent),
            );
          },
        ),
      ),
      PvpBattleBlocPhase.victoryRewards => PvpVictoryResultScreen(
        goldEarned: state.arenaRewardGold ?? 0,
        levelDifference: state.arenaLevelDifference,
        onContinue: () {
          context.read<PvpBattleBloc>().add(
            const PvpBattleBlocEvent.battleExited(),
          );
          context.pop(true);
        },
      ),
      PvpBattleBlocPhase.ready ||
      PvpBattleBlocPhase.animating ||
      PvpBattleBlocPhase.result => _buildBattlePhase(context, state),
    };
  }

  Widget _buildBattlePhase(BuildContext context, PvpBattleBlocState state) {
    if (state.isArenaFight &&
        !state.encounterIntroComplete &&
        state.phase == PvpBattleBlocPhase.ready &&
        state.opponentUnit != null) {
      return ArenaEncounterIntro(
        opponentUnit: state.opponentUnit!,
        onComplete: () {
          context.read<PvpBattleBloc>().add(
            const PvpBattleBlocEvent.encounterIntroDismissed(),
          );
        },
      );
    }

    final bossPhase = BossPhaseDisplay(
      avatarUnit: state.playerUnit,
      bossUnit: state.opponentUnit,
      animationQueue: state.animationQueue,
      outcome: state.outcome,
      transitionLabel: 'Arena Fight!',
      onBossPhaseStart: () {
        context.read<PvpBattleBloc>().add(
          const PvpBattleBlocEvent.fightStarted(),
        );
      },
      onAnimationComplete: () {
        context.read<PvpBattleBloc>().add(
          const PvpBattleBlocEvent.animationCompleted(),
        );
      },
      onContinue: () {
        final isVictory = state.outcome?.result == BattleResult.victory;
        if (isVictory && state.isArenaFight) {
          // Transition to reward screen for arena victories
          context.read<PvpBattleBloc>().add(
            const PvpBattleBlocEvent.continuePressed(),
          );
        } else {
          // Defeat or non-arena: pop back immediately
          context.read<PvpBattleBloc>().add(
            const PvpBattleBlocEvent.battleExited(),
          );
          context.pop(isVictory);
        }
      },
    );

    if (state.encounterIntroComplete) {
      return bossPhase
          .animate()
          .fadeIn(duration: 800.ms)
          .slideY(
            begin: 0.05,
            end: 0,
            duration: 800.ms,
            curve: Curves.easeOut,
          );
    }

    return bossPhase;
  }
}
