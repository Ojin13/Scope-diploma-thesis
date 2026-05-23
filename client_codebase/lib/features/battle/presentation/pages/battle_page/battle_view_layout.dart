import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_display_state.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';
import 'package:scope/features/battle/presentation/animation/projectile_overlay.dart';
import 'package:scope/features/battle/presentation/animation/tendril_overlay.dart';
import 'package:scope/features/battle/presentation/pages/battle_page/bloc/battle_bloc.dart';
import 'package:scope/features/battle/presentation/widgets/battle_bottom_section.dart';
import 'package:scope/features/battle/presentation/widgets/battle_start_cta_overlay.dart';
import 'package:scope/features/battle/presentation/widgets/battle_status_indicator.dart';
import 'package:scope/features/battle/presentation/widgets/battle_turn_order_header.dart';
import 'package:scope/features/battle/presentation/widgets/battlefield_area.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

const _battlefieldFlex = 4;

const _bottomSectionFlex = 8;

const _groundBleed = 60.0;

// Stateless layout for the active battle phase. Composes the turn order header, battlefield
// area, stats panel, action bar, and start CTA overlay. All state lives in BattleBlocState.
class BattleViewLayout extends StatelessWidget {
  const BattleViewLayout({
    required this.state,
    required this.unitRegistry,
    required this.displayState,
    required this.projectileOverlayKey,
    required this.tendrilOverlayKey,
    required this.playerUnits,
    required this.enemyUnits,
    required this.onForfeitPressed,
    super.key,
  });

  final BattleBlocState state;
  final BattleUnitRegistry unitRegistry;
  final BattleAnimationDisplayState displayState;
  final GlobalKey<ProjectileOverlayState> projectileOverlayKey;
  final GlobalKey<TendrilOverlayState> tendrilOverlayKey;
  final List<BattleUnit> playerUnits;
  final List<BattleUnit> enemyUnits;
  final VoidCallback onForfeitPressed;

  @override
  Widget build(BuildContext context) {
    final isPlayerTurn = state.phase == BattleBlocPhase.awaitingInput;
    final highlightedId =
        displayState.highlightedUnitId ?? state.activeUnit?.id;
    final displayed = displayState.displayedUnits;

    final inspectedUnit = state.inspectedUnitId != null
        ? displayed[state.inspectedUnitId]
        : null;
    final statsUnit =
        inspectedUnit ??
        (displayState.statsDisplayUnitId != null
            ? displayed[displayState.statsDisplayUnitId]
            : state.activeUnit);

    final statsDisplayData = displayState.computeStatsForUnit(statsUnit);

    final allUnits = {
      for (final u in [...state.playerUnits, ...state.enemyUnits]) u.id: u,
    };

    return Stack(
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BattleTurnOrderHeader(
              timelinePreview: displayState.displayedTimeline,
              units: allUnits,
              onForfeitPressed: onForfeitPressed,
            ),
            _AutoBattleToggle(
              isEnabled: state.isAutoBattleEnabled,
              onPressed: () => context.read<BattleBloc>().add(
                const BattleBlocEvent.autoBattleToggled(),
              ),
            ),
            // Fixed-height slot reserved for the status banner so the battlefield below never shifts
            // when the banner appears or leaves.
            SizedBox(
              height: 40,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xxs,
                ),
                child: Center(
                  child: BattleStatusIndicator(
                    text: displayState.battleStatusText,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: _battlefieldFlex,
              child: Transform.translate(
                offset: displayState.battlefieldShakeOffset,
                child: BattlefieldArea(
                  playerUnits: playerUnits,
                  enemyUnits: enemyUnits,
                  validTargetIds: state.validTargetIds,
                  isTargetingActive:
                      isPlayerTurn &&
                      (state.selectedSkillId != null || state.isSwapMode),
                  activeUnitId: highlightedId,
                  inspectedUnitId: state.inspectedUnitId,
                  unitRegistry: unitRegistry,
                  projectileOverlayKey: projectileOverlayKey,
                  tendrilOverlayKey: tendrilOverlayKey,
                  onUnitTapped: isPlayerTurn
                      ? (unit) => context.read<BattleBloc>().add(
                          BattleBlocEvent.unitTapped(unitId: unit.id),
                        )
                      : null,
                ),
              ),
            ),

            const SizedBox(height: _groundBleed),
            Expanded(
              flex: _bottomSectionFlex,
              child: ColoredBox(
                color: Colors.red,
                child: BattleBottomSection(
                  statsDisplayData: statsDisplayData,
                  statsDisplayUnitId: statsUnit?.id,
                  activeUnit: state.activeUnit,
                  inspectedUnit: inspectedUnit,
                  isPlayerTurn: isPlayerTurn,
                  selectedSkillId: state.selectedSkillId,
                  isSwapMode: state.isSwapMode,
                  hasSwapTargets: state.validSwapTargets.isNotEmpty,
                  skillPendingConfirmation: state.skillPendingConfirmation,
                  isSkipSelected: state.isSkipSelected,
                  availableSkills: state.availableSkills,
                  inspectedUnitSkills: state.inspectedUnitSkills,
                  onSkillSelected: (skillId) => context.read<BattleBloc>().add(
                    BattleBlocEvent.skillSelected(skillId: skillId),
                  ),
                  onSkillCancelled: () => context.read<BattleBloc>().add(
                    const BattleBlocEvent.skillCancelled(),
                  ),
                  onSwapToggled: () => context.read<BattleBloc>().add(
                    const BattleBlocEvent.swapModeToggled(),
                  ),
                  onSkillConfirmed: () => context.read<BattleBloc>().add(
                    const BattleBlocEvent.skillConfirmed(),
                  ),
                  onSkipToggled: () => context.read<BattleBloc>().add(
                    const BattleBlocEvent.skipModeToggled(),
                  ),
                  onSkipConfirmed: () => context.read<BattleBloc>().add(
                    const BattleBlocEvent.skipTurnSelected(),
                  ),
                  inspectedSelectedSkillId: state.inspectedSelectedSkillId,
                  onInspectedSkillSelected: (skillId) =>
                      context.read<BattleBloc>().add(
                        BattleBlocEvent.inspectedSkillSelected(
                          skillId: skillId,
                        ),
                      ),
                  onInspectedSkillCancelled: () =>
                      context.read<BattleBloc>().add(
                        const BattleBlocEvent.skillCancelled(),
                      ),
                ),
              ),
            ),
          ],
        ),
        BattleStartCtaOverlay(visible: state.showStartCta),
      ],
    );
  }
}

class _AutoBattleToggle extends StatelessWidget {
  const _AutoBattleToggle({
    required this.isEnabled,
    required this.onPressed,
  });

  final bool isEnabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppContainer(
            onTap: onPressed,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            backgroundColor: isEnabled
                ? AppColorType.primaryDark
                : AppColorType.black,
            borderColor: isEnabled
                ? AppColorType.primary
                : AppColorType.containerDecoration,
            showBorder: true,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(
                  icon: isEnabled ? Icons.smart_toy : Icons.smart_toy_outlined,
                  size: 16,
                  color: isEnabled
                      ? AppColorType.textPrimary
                      : AppColorType.textLight,
                ),
                const SizedBox(width: AppSpacing.xs),
                AppText.small(
                  isEnabled ? 'Auto-Battle: ON' : 'Auto-Battle: OFF',
                  colorType: isEnabled
                      ? AppColorType.textPrimary
                      : AppColorType.textLight,
                  boldText: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
