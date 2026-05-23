import 'dart:math';

import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';
import 'package:scope/features/battle/presentation/widgets/battlefield_unit_square.dart';

class FormationRow extends StatelessWidget {
  const FormationRow({
    required this.units,
    required this.isPlayerSide,
    required this.validTargetIds,
    required this.isTargetingActive,
    required this.unitRegistry,
    this.activeUnitId,
    this.inspectedUnitId,
    this.onUnitTapped,
    super.key,
  });

  final List<BattleUnit> units;
  final bool isPlayerSide;
  final Set<String> validTargetIds;
  final bool isTargetingActive;
  final BattleUnitRegistry unitRegistry;
  final String? activeUnitId;
  final String? inspectedUnitId;
  final void Function(BattleUnit unit)? onUnitTapped;

  // Orders FormationPositions along the visual left→right axis for this side.
  int _positionOrder(FormationPosition position) {
    return switch (position) {
      FormationPosition.back => isPlayerSide ? 0 : 2,
      FormationPosition.middle => 1,
      FormationPosition.front => isPlayerSide ? 2 : 0,
    };
  }

  // Visual sprite scale as a function of surviving unit count. Layout box stays 90px; scaling
  // happens at paint time with a bottom-center anchor.
  double _unitScale(int count) => switch (count) {
    <= 1 => 1.35,
    2 => 1.2,
    _ => 1.0,
  };

  @override
  Widget build(BuildContext context) {
    if (units.isEmpty) {
      return const SizedBox.shrink();
    }

    final sorted = [...units]
      ..sort(
        (a, b) =>
            _positionOrder(a.position).compareTo(_positionOrder(b.position)),
      );
    final slotMap = {
      for (var i = 0; i < sorted.length; i++) sorted[i].id: i,
    };
    final targetScale = _unitScale(units.length);

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final slotW = availableWidth / max(units.length, 1);

        return Stack(
          clipBehavior: Clip.none,
          children: [
            for (final unit in units)
              AnimatedPositioned(
                key: ValueKey(unit.id),
                duration: BattleAnimationConfig.formationSlideDuration,
                curve: Curves.easeInOut,
                left: slotMap[unit.id]! * slotW,
                bottom: BattlefieldUnitSquare.squareSize * 0.40,
                width: slotW,
                child: Center(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: targetScale),
                    duration: BattleAnimationConfig.formationSlideDuration,
                    curve: Curves.easeInOut,
                    builder: (context, scale, _) {
                      return BattlefieldUnitSquare(
                        unit: unit,
                        isPlayerSide: isPlayerSide,
                        isActiveUnit: unit.id == activeUnitId,
                        isValidTarget: validTargetIds.contains(unit.id),
                        isTargetingActive: isTargetingActive,
                        isInspected: unit.id == inspectedUnitId,
                        formationScale: scale,
                        unitRegistry: unitRegistry,
                        onTap: onUnitTapped != null && unit.isAlive
                            ? () => onUnitTapped!(unit)
                            : null,
                      );
                    },
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
