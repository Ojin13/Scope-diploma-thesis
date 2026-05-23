import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_bundle.dart';
import 'package:scope/features/battle/presentation/animation/projectile_overlay.dart';
import 'package:scope/features/battle/presentation/animation/tendril_overlay.dart';
import 'package:scope/features/battle/presentation/modals/forfeit_battle_confirmation_modal.dart';
import 'package:scope/features/battle/presentation/pages/battle_page/battle_view_layout.dart';
import 'package:scope/features/battle/presentation/pages/battle_page/bloc/battle_bloc.dart';

// Stateful animation shell for the active battle phase. Owns the animation infrastructure
// (registry, choreographer, orchestrator) and delegates all state and interaction logic to
// BattleBloc. Uses BlocConsumer for reactive animation queue processing.
class BattleView extends StatefulWidget {
  const BattleView({super.key});

  @override
  State<BattleView> createState() => _BattleViewState();
}

class _BattleViewState extends State<BattleView> {
  late final BattleAnimationBundle _bundle;
  final GlobalKey<ProjectileOverlayState> _projectileOverlayKey =
      GlobalKey<ProjectileOverlayState>();
  final GlobalKey<TendrilOverlayState> _tendrilOverlayKey =
      GlobalKey<TendrilOverlayState>();

  @override
  void initState() {
    super.initState();
    _bundle = BattleAnimationBundle(
      onStateUpdate: () {
        if (mounted) {
          setState(() {});
        }
      },
      onComplete: () {
        if (mounted) {
          context.read<BattleBloc>().add(
            const BattleBlocEvent.animationCompleted(),
          );
        }
      },
      isMounted: () => mounted,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _bundle.registry.projectileOverlay = _projectileOverlayKey.currentState;
      _bundle.registry.tendrilOverlay = _tendrilOverlayKey.currentState;

      final state = context.read<BattleBloc>().state;
      _syncDisplayedUnits(state);
      _bundle.displayState.displayedTimeline = state.timelinePreview;

      if (state.phase == BattleBlocPhase.animating &&
          state.animationQueue.isNotEmpty &&
          !state.animationQueueStarted) {
        unawaited(_handleIntroAndQueue(state));
      }
    });
  }

  @override
  void dispose() {
    _bundle.dispose();
    super.dispose();
  }

  void _syncDisplayedUnits(BattleBlocState state) {
    _bundle.displayState.syncFromBlocState([
      ...state.playerUnits,
      ...state.enemyUnits,
    ]);
  }

  bool _introInFlight = false;

  Future<void> _handleIntroAndQueue(BattleBlocState state) async {
    _introInFlight = true;
    context.read<BattleBloc>().add(
      const BattleBlocEvent.animationQueueStarted(),
    );

    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) {
      _introInFlight = false;
      return;
    }
    context.read<BattleBloc>().add(
      const BattleBlocEvent.startCtaDismissed(),
    );
    _introInFlight = false;
    unawaited(_bundle.orchestrator.processQueue(state.animationQueue));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BattleBloc, BattleBlocState>(
      listener: (context, state) {
        if (state.phase == BattleBlocPhase.awaitingInput) {
          _syncDisplayedUnits(state);
          _bundle.displayState.displayedTimeline = state.timelinePreview;
          _bundle.displayState.highlightedUnitId = state.activeUnit?.id;
          _bundle.displayState.statsDisplayUnitId = null;
        }

        if (state.phase == BattleBlocPhase.animating &&
            state.animationQueue.isNotEmpty &&
            !_bundle.orchestrator.isRunning &&
            !_introInFlight) {
          if (!state.animationQueueStarted) {
            unawaited(_handleIntroAndQueue(state));
          } else {
            unawaited(_bundle.orchestrator.processQueue(state.animationQueue));
          }
        }
      },
      builder: (context, state) {
        return BattleViewLayout(
          state: state,
          unitRegistry: _bundle.registry,
          displayState: _bundle.displayState,
          projectileOverlayKey: _projectileOverlayKey,
          tendrilOverlayKey: _tendrilOverlayKey,
          playerUnits: _bundle.displayState.resolveVisibleUnits(
            state.playerUnits,
          ),
          enemyUnits: _bundle.displayState.resolveVisibleUnits(
            state.enemyUnits,
          ),
          onForfeitPressed: () async {
            final confirmed = await ForfeitBattleConfirmationModal.show();
            if (confirmed && context.mounted) {
              context.read<BattleBloc>().add(
                const BattleBlocEvent.battleForfeited(),
              );
              context.pop();
            }
          },
        );
      },
    );
  }
}
