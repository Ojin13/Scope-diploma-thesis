import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';
import 'package:scope/features/battle/presentation/widgets/turn_order_bar.dart';
import 'package:scope_design/scope_design.dart';

class BattleTurnOrderHeader extends StatelessWidget {
  const BattleTurnOrderHeader({
    required this.timelinePreview,
    required this.units,
    required this.onForfeitPressed,
    super.key,
  });

  final List<TimelineEntry> timelinePreview;
  final Map<String, BattleUnit> units;
  final VoidCallback onForfeitPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Stack(
        children: [
          TurnOrderBar(
            timelinePreview: timelinePreview,
            units: units,
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Center(
              child: AppIconButton(
                icon: Icons.close,
                iconColor: AppColorType.textLight,
                size: 20,
                onPressed: onForfeitPressed,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
