import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/features/battle/presentation/pages/battle_page/battle_view.dart';
import 'package:scope/features/battle/presentation/pages/battle_page/bloc/battle_bloc.dart';
import 'package:scope/features/battle/presentation/widgets/battle_background.dart';
import 'package:scope/features/battle/presentation/widgets/battle_result_screen.dart';
import 'package:scope/features/battle/presentation/widgets/boss_phase_display.dart';
import 'package:scope_design/scope_design.dart';

// Phase-routing scaffold for the battle page. Routes to loading, error, soldier phase, boss
// phase, or result screen based on BattleBlocPhase. Overlays a quest background when
// available.
class BattlePageContent extends StatelessWidget {
  const BattlePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: BlocBuilder<BattleBloc, BattleBlocState>(
          builder: (context, state) {
            final phaseWidget = switch (state.phase) {
              BattleBlocPhase.loading => const _LoadingView(),
              BattleBlocPhase.error => _ErrorView(
                message: state.errorMessage,
              ),
              BattleBlocPhase.animating ||
              BattleBlocPhase.awaitingInput => const BattleView(),
              BattleBlocPhase.bossPhase => BossPhaseDisplay(
                avatarUnit: state.avatarUnit,
                bossUnit: state.bossUnit,
                animationQueue: state.animationQueue,
                outcome: state.outcome,
                rewards: state.rewards,
                onAnimationComplete: () {
                  context.read<BattleBloc>().add(
                    const BattleBlocEvent.animationCompleted(),
                  );
                },
                onBossPhaseStart: () {
                  context.read<BattleBloc>().add(
                    const BattleBlocEvent.bossPhaseStarted(),
                  );
                },
                onContinue: () {
                  context.read<BattleBloc>().add(
                    const BattleBlocEvent.battleExited(),
                  );
                  context.pop();
                },
              ),
              BattleBlocPhase.result => BattleResultScreen(
                outcome: state.outcome!,
                rewards: state.rewards,
                onContinue: () {
                  context.read<BattleBloc>().add(
                    const BattleBlocEvent.battleExited(),
                  );
                  context.pop();
                },
              ),
            };

            final safeContent = SafeArea(
              bottom: false,
              child: phaseWidget,
            );

            if (state.questImagePath != null &&
                state.questImagePath!.isNotEmpty) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  BattleBackground(imagePath: state.questImagePath!),
                  safeContent,
                ],
              );
            }

            return safeContent;
          },
        ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: AppSpacing.md),
          AppText.body('Preparing battle...'),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: AppSpacing.md),
            AppText.body(
              message ?? 'Something went wrong.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppContainer(
              backgroundColor: AppColorType.secondary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.smx,
              ),
              onTap: () => context.pop(),
              child: AppText.body(
                'Go Back',
                colorType: AppColorType.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
