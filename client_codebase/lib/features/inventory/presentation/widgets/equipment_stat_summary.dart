import 'package:flutter/material.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope_design/scope_design.dart';

class EquipmentStatSummary extends StatelessWidget {
  const EquipmentStatSummary({required this.loadout, super.key});

  final List<EquippedItem> loadout;

  @override
  Widget build(BuildContext context) {
    final totals = _computeTotalStats();

    if (totals.isEmpty) {
      return AppContainer(
        backgroundColor: AppColorType.container,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Center(
          child: AppText.body(
            'No equipment bonuses',
            colorType: AppColorType.textLight,
          ),
        ),
      );
    }

    final sortedEntries = totals.entries.toList()
      ..sort((a, b) => a.key.index.compareTo(b.key.index));

    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.medium('Equipment Bonuses', boldText: true),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: sortedEntries.map((entry) {
              return SizedBox(
                width: 150,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: AppText.body(
                        entry.key.displayName,
                        boldText: true,
                      ),
                    ),
                    AppText.body(
                      '+${entry.key.displayValue(entry.value)}',
                      colorType: AppColorType.primary,
                      boldText: true,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Map<GameStatKey, int> _computeTotalStats() {
    final totals = <GameStatKey, int>{};

    for (final item in loadout) {
      for (final entry in item.itemInstance.totalStats.entries) {
        totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
      }
    }

    totals.removeWhere((key, value) => value == 0);

    return totals;
  }
}
