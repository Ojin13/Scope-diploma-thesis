import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';
import 'package:scope/features/battle/presentation/animation/projectile_overlay.dart';
import 'package:scope/features/battle/presentation/animation/tendril_overlay.dart';
import 'package:scope/features/battle/presentation/widgets/battlefield_unit_square.dart';
import 'package:scope/features/battle/presentation/widgets/formation_row.dart';
import 'package:scope_design/scope_design.dart';

class BattlefieldArea extends StatelessWidget {
  const BattlefieldArea({
    required this.playerUnits,
    required this.enemyUnits,
    required this.validTargetIds,
    required this.isTargetingActive,
    required this.unitRegistry,
    required this.projectileOverlayKey,
    required this.tendrilOverlayKey,
    this.activeUnitId,
    this.inspectedUnitId,
    this.onUnitTapped,
    super.key,
  });

  final List<BattleUnit> playerUnits;
  final List<BattleUnit> enemyUnits;
  final Set<String> validTargetIds;
  final bool isTargetingActive;
  final BattleUnitRegistry unitRegistry;
  final GlobalKey<ProjectileOverlayState> projectileOverlayKey;
  final GlobalKey<TendrilOverlayState> tendrilOverlayKey;
  final String? activeUnitId;
  final String? inspectedUnitId;
  final void Function(BattleUnit unit)? onUnitTapped;

  List<BattleUnit> _sortPlayerUnits() {
    const order = [
      FormationPosition.back,
      FormationPosition.middle,
      FormationPosition.front,
    ];
    return List<BattleUnit>.from(playerUnits)..sort(
      (a, b) => order.indexOf(a.position).compareTo(order.indexOf(b.position)),
    );
  }

  List<BattleUnit> _sortEnemyUnits() {
    const order = [
      FormationPosition.front,
      FormationPosition.middle,
      FormationPosition.back,
    ];
    return List<BattleUnit>.from(enemyUnits)..sort(
      (a, b) => order.indexOf(a.position).compareTo(order.indexOf(b.position)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sortedPlayer = _sortPlayerUnits();
    final sortedEnemy = _sortEnemyUnits();

    return Column(
      children: [
        // Battlefield with projectile overlay
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Units in FormationRow are positioned bottom: squareSize * 0.72 inside this Stack. The
              // ground's top edge must match that Y so the characters look like they're standing on it,
              // regardless of screen size.
              const unitFeetOffset = BattlefieldUnitSquare.squareSize * 1.1;
              final groundTop = constraints.maxHeight - unitFeetOffset;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  // Ground strip: top aligns with the units' feet, extends down to (and past) the bottom of
                  // the battlefield Stack.
                  Positioned(
                    left: 0,
                    right: 0,
                    top: groundTop,
                    bottom: -60,
                    child: const FadingEdge(
                      isVertical: true,
                      fadeStart: false,
                      fadeEndColor: AppColorType.containerHeader,
                      fadeFraction: 0.3,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              'lib/app/assets/images/sandy_road.png',
                            ),
                            fit: BoxFit.fitWidth,
                            repeat: ImageRepeat.repeatX,
                            alignment: Alignment.topCenter,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Formation rows
                  Container(
                    height: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    child: Row(
                      children: [
                        // Player side
                        Expanded(
                          child: FormationRow(
                            units: sortedPlayer,
                            isPlayerSide: true,
                            validTargetIds: validTargetIds,
                            isTargetingActive: isTargetingActive,
                            unitRegistry: unitRegistry,
                            activeUnitId: activeUnitId,
                            inspectedUnitId: inspectedUnitId,
                            onUnitTapped: onUnitTapped,
                          ),
                        ),

                        const SizedBox(width: AppSpacing.lg),

                        // Enemy side
                        Expanded(
                          child: FormationRow(
                            units: sortedEnemy,
                            isPlayerSide: false,
                            validTargetIds: validTargetIds,
                            isTargetingActive: isTargetingActive,
                            unitRegistry: unitRegistry,
                            activeUnitId: activeUnitId,
                            inspectedUnitId: inspectedUnitId,
                            onUnitTapped: onUnitTapped,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Tendril overlay sits below projectiles so impact VFX renders on top of the tendril.
                  Positioned.fill(
                    child: IgnorePointer(
                      child: TendrilOverlay(
                        key: tendrilOverlayKey,
                        registry: unitRegistry,
                      ),
                    ),
                  ),

                  // Projectile overlay pinned below the status stack so banner text is never obscured by a
                  // sprite in flight.
                  Positioned.fill(
                    child: IgnorePointer(
                      child: ProjectileOverlay(
                        key: projectileOverlayKey,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
