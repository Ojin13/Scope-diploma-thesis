import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class DerivedGameStats {
  const DerivedGameStats({
    required this.critChance,
    required this.dodgeChance,
    required this.physicalDamageReduction,
    required this.magicDamageReduction,
  });

  final double critChance;
  final double dodgeChance;
  final double physicalDamageReduction;
  final double magicDamageReduction;
}

class GameStatCard extends StatelessWidget {
  const GameStatCard({
    required this.stats,
    this.showSign = true,
    this.applyDisplayFactor = true,
    this.derivedStats,
    this.projectedStats,
    this.projectedDerivedStats,
    super.key,
  });

  final Map<GameStatKey, int> stats;
  final bool showSign;

  // set to false when passing pre-computed combat sheet values
  final bool applyDisplayFactor;
  final DerivedGameStats? derivedStats;
  final Map<GameStatKey, int>? projectedStats;
  final DerivedGameStats? projectedDerivedStats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) {
      return const SizedBox.shrink();
    }

    final sortedEntries = stats.entries.toList()
      ..sort((a, b) => a.key.index.compareTo(b.key.index));

    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.smx),
      child: Column(
        children: [
          for (var index = 0; index < sortedEntries.length; index++) ...[
            _buildStatRow(sortedEntries[index].key, sortedEntries[index].value),
            if (index < sortedEntries.length - 1)
              const SizedBox(height: AppSpacing.xxs),
          ],
          if (derivedStats != null) ...[
            const SizedBox(height: AppSpacing.sm),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),
            ..._buildDerivedRows(),
          ],
        ],
      ),
    );
  }

  Widget _buildStatRow(GameStatKey statKey, int value) {
    final displayVal = applyDisplayFactor ? statKey.displayValue(value) : value;
    final formattedValue = showSign && displayVal >= 0
        ? '+$displayVal'
        : '$displayVal';

    final projectedValue = projectedStats?[statKey];
    _ProjectionDelta? delta;
    if (projectedValue != null) {
      final projectedDisplayVal = applyDisplayFactor
          ? statKey.displayValue(projectedValue)
          : projectedValue;
      final diff = projectedDisplayVal - displayVal;
      if (diff != 0) {
        delta = _ProjectionDelta(
          projectedDisplay: '$projectedDisplayVal',
          isIncrease: diff > 0,
        );
      }
    }

    return _buildRow(
      icon: statKey.icon,
      label: statKey.displayName,
      value: formattedValue,
      delta: delta,
    );
  }

  List<Widget> _buildDerivedRows() {
    final derived = derivedStats!;
    final projected = projectedDerivedStats;
    final entries = [
      (
        CupertinoIcons.exclamationmark_square,
        'Crit Chance',
        derived.critChance,
        projected?.critChance,
      ),
      (
        CupertinoIcons.arrow_left_right_square_fill,
        'Dodge Chance',
        derived.dodgeChance,
        projected?.dodgeChance,
      ),
      (
        CupertinoIcons.shield_lefthalf_fill,
        'Physical damage reduction',
        derived.physicalDamageReduction,
        projected?.physicalDamageReduction,
      ),
      (
        CupertinoIcons.wand_rays,
        'Magic damage reduction',
        derived.magicDamageReduction,
        projected?.magicDamageReduction,
      ),
    ];

    return [
      for (var index = 0; index < entries.length; index++) ...[
        _buildDerivedRow(
          icon: entries[index].$1,
          label: entries[index].$2,
          currentValue: entries[index].$3,
          projectedValue: entries[index].$4,
        ),
        if (index < entries.length - 1) const SizedBox(height: AppSpacing.xxs),
      ],
    ];
  }

  Widget _buildDerivedRow({
    required IconData icon,
    required String label,
    required double currentValue,
    double? projectedValue,
  }) {
    final currentFormatted = '${(currentValue * 100).toStringAsFixed(1)}%';

    _ProjectionDelta? delta;
    if (projectedValue != null) {
      final diff = projectedValue - currentValue;
      // epsilon avoids floating-point noise
      if (diff.abs() > 0.0001) {
        delta = _ProjectionDelta(
          projectedDisplay: '${(projectedValue * 100).toStringAsFixed(1)}%',
          isIncrease: diff > 0,
        );
      }
    }

    return _buildRow(
      icon: icon,
      label: label,
      value: currentFormatted,
      delta: delta,
    );
  }

  Widget _buildRow({
    required IconData icon,
    required String label,
    required String value,
    _ProjectionDelta? delta,
  }) {
    final valueColor = delta != null
        ? (delta.isIncrease ? AppColorType.primary : AppColorType.error)
        : AppColorType.textLight;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
      child: Row(
        children: [
          AppIcon(
            icon: icon,
            size: AppSpacing.md,
            color: AppColorType.primary,
          ),
          const SizedBox(width: AppSpacing.xs),
          AppText.body(
            label,
            colorType: AppColorType.textLight,
          ),
          const Expanded(
            child: Divider(
              indent: AppSpacing.mdx,
              endIndent: AppSpacing.mdx,
              thickness: 0,
            ),
          ),
          if (delta != null) ...[
            AppIcon(
              icon: delta.isIncrease
                  ? Icons.arrow_upward_rounded
                  : Icons.arrow_downward_rounded,
              size: AppSpacing.smx,
              color: valueColor,
            ),
            const SizedBox(width: AppSpacing.xxs),
            AppText.medium(
              delta.projectedDisplay,
              colorType: valueColor,
            ),
          ] else
            AppText.medium(
              value,
              colorType: AppColorType.textLight,
            ),
        ],
      ),
    );
  }
}

class _ProjectionDelta {
  const _ProjectionDelta({
    required this.projectedDisplay,
    required this.isIncrease,
  });

  final String projectedDisplay;
  final bool isIncrease;
}
