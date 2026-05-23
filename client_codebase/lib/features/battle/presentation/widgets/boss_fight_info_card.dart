import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/presentation/widgets/animated_hp_bar.dart';
import 'package:scope/features/battle/presentation/widgets/battle_stat_row.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// Info card shown below the portrait in boss fight / PvP screens. Displays unit name, level
// & class, HP bar, and full combat stats inside a dark container.
class BossFightInfoCard extends StatelessWidget {
  const BossFightInfoCard({
    required this.name,
    required this.currentHp,
    required this.maxHp,
    required this.hpFraction,
    required this.hpBarKey,
    required this.stats,
    this.level,
    this.avatarClass,
    super.key,
  });

  final String name;
  final int? level;
  final AvatarClass? avatarClass;
  final int currentHp;
  final int maxHp;
  final double hpFraction;
  final GlobalKey<AnimatedHpBarState> hpBarKey;
  final CombatSheet stats;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.containerHeader,
      showBorder: true,
      borderColor: AppColorType.secondaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Name.
          Row(
            children: [
              Expanded(
                child: AppText.body(
                  name,
                  boldText: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          if (level != null) ...[
            const SizedBox(width: AppSpacing.sm),
            AppText.small(
              'Level $level ${avatarClass != null ? avatarClass!.name.capitalize() : ''}',
              colorType: AppColorType.textLight,
            ),
          ],

          const SizedBox(height: AppSpacing.sm),

          // HP label with heart icon.
          Row(
            children: [
              const AppIcon(
                icon: Icons.favorite,
                color: AppColorType.errorLight,
                size: AppSpacing.smx,
              ),
              const SizedBox(width: AppSpacing.xs),
              AppText.small(
                '$currentHp / $maxHp HP',
                colorType: AppColorType.textLight,
                boldText: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),

          // Animated HP bar with ghost drain.
          AnimatedHpBar(
            key: hpBarKey,
            fraction: hpFraction,
            maxHp: maxHp,
            barHeight: 6,
          ),

          const SizedBox(height: AppSpacing.sm),

          _StatsTable(stats: stats),
        ],
      ),
    );
  }
}

class _StatsTable extends StatelessWidget {
  const _StatsTable({required this.stats});

  final CombatSheet stats;

  @override
  Widget build(BuildContext context) {
    final critPercent = (stats.critChance * 100).round();
    final dodgePercent = (stats.dodgeChance * 100).round();
    final physicalDrPercent = (stats.physicalDamageReduction * 100).round();
    final magicDrPercent = (stats.magicDamageReduction * 100).round();

    return Column(
      children: [
        BattleStatRow(label: 'Physical Damage', value: stats.attackPower),
        BattleStatRow(label: 'Magical Power', value: stats.magicPower),
        BattleStatRow(
          label: 'Physical Armor',
          value: physicalDrPercent,
          suffix: '%',
        ),
        BattleStatRow(
          label: 'Magical Armor',
          value: magicDrPercent,
          suffix: '%',
        ),
        BattleStatRow(label: 'Speed', value: stats.speedRating),
        BattleStatRow(
          label: 'Critical Chance',
          value: critPercent,
          suffix: '%',
        ),
        BattleStatRow(
          label: 'Dodge Chance',
          value: dodgePercent,
          suffix: '%',
        ),
      ],
    );
  }
}
