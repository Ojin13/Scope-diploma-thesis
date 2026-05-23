import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/presentation/helpers/effect_visual_helper.dart';
import 'package:scope/features/battle/presentation/models/unit_display_stats.dart';
import 'package:scope/features/battle/presentation/widgets/battle_stat_row.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// Shows the active/animating unit's stats in a compact panel. Displays effective combat
// stats for the selected unit, reflecting any active buffs and debuffs. All values are
// pre-computed in UnitDisplayStats - this widget is a pure renderer.
class BattleStatsPanel extends StatelessWidget {
  const BattleStatsPanel({
    required this.stats,
    this.extraBottomPadding = 0,
    super.key,
  });

  final UnitDisplayStats? stats;

  final double extraBottomPadding;

  @override
  Widget build(BuildContext context) {
    if (stats == null) {
      return const SizedBox.shrink();
    }

    final displayStats = stats!;

    return AppContainer(
      roundBL: false,
      roundBR: false,
      backgroundColor: AppColorType.containerHeader,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm + extraBottomPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildUnitInfoHeader(displayStats),
          const SizedBox(height: AppSpacing.xs),
          AppProgressBar(
            value: displayStats.currentHp.toDouble(),
            maxValue: displayStats.maxHp.toDouble(),
            height: 8,
            useHpLikeColors: true,
            labelAbove: true,
            showProgressDividers: false,
            backgroundColor: AppColorType.black,
            customLabel: Row(
              children: [
                const AppIcon(
                  icon: Icons.favorite,
                  color: AppColorType.errorLight,
                  size: AppSpacing.md,
                ),
                const SizedBox(width: AppSpacing.xs),
                AppText.medium(
                  '${displayStats.currentHp} / ${displayStats.maxHp} HP',
                  colorType: AppColorType.textLight,
                  boldText: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    BattleStatRow(
                      label: 'Physical Damage',
                      value: displayStats.effectiveAttack,
                      modifier: displayStats.strengthMod,
                    ),
                    BattleStatRow(
                      label: 'Magical Power',
                      value: displayStats.effectiveMagic,
                      modifier: displayStats.intelligenceMod,
                    ),
                    BattleStatRow(
                      label: 'Physical Armor',
                      value: (displayStats.physicalDrPercent * 100).round(),
                      suffix: '%',
                      modifier: displayStats.physicalDrMod,
                    ),
                    BattleStatRow(
                      label: 'Magical Armor',
                      value: (displayStats.magicDrPercent * 100).round(),
                      suffix: '%',
                      modifier: displayStats.magicDrMod,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  children: [
                    BattleStatRow(
                      label: 'Speed',
                      value: displayStats.effectiveSpeed,
                      modifier: displayStats.speedMod,
                    ),
                    BattleStatRow(
                      label: 'Critical Chance',
                      value: displayStats.critPercent,
                      suffix: '%',
                      modifier: displayStats.critMod,
                    ),
                    BattleStatRow(
                      label: 'Dodge Chance',
                      value: displayStats.dodgePercent,
                      suffix: '%',
                      modifier: displayStats.dodgeMod,
                    ),
                    BattleStatRow(
                      label: 'Max Vitality',
                      value: displayStats.effectiveMaxHp,
                      modifier: displayStats.vitalityMod,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (displayStats.activeEffects.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            _ActiveEffectsSection(effects: displayStats.activeEffects),
          ],
        ],
      ),
    );
  }

  Widget _buildUnitInfoHeader(UnitDisplayStats displayStats) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.xs),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              AppText.body(
                displayStats.className ?? displayStats.name,
                fontFamily: AppFontFamily.eightBitDragon,
              ),
              if (displayStats.level != null) ...[
                const SizedBox(width: AppSpacing.sm),
                AppText.small(
                  'Level ${displayStats.level}',
                  colorType: AppColorType.textLight,
                ),
              ],
            ],
          ),
        ),

        if (displayStats.className != null) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            displayStats.name,
            colorType: AppColorType.textLight,
          ),
        ],
      ],
    );
  }
}

class _ActiveEffectsSection extends StatelessWidget {
  const _ActiveEffectsSection({required this.effects});

  final List<ActiveEffect> effects;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.auto_awesome,
              size: 16,
              color: AppColorType.ternary,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppText.medium(
              'Active Effects',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ],
        ),
        const SizedBox(height: 6),
        AppContainer(
          customRadius: 4,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.sm,
          ),
          backgroundColor: AppColorType.black,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < effects.length; i++) ...[
                if (i > 0) const SizedBox(height: AppSpacing.xs),
                _ActiveEffectRow(effect: effects[i]),
                if (i != effects.length - 1) ...[
                  const SizedBox(height: AppSpacing.xs),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ActiveEffectRow extends StatelessWidget {
  const _ActiveEffectRow({required this.effect});

  final ActiveEffect effect;

  @override
  Widget build(BuildContext context) {
    final visual = resolveEffectVisual(effect);

    final isBuff = effect.category == EffectCategory.buff;
    final backgroundColor = isBuff
        ? AppColorType.primaryDeep
        : AppColorType.error;

    return Row(
      children: [
        AppContainer(
          customRadius: 100,
          padding: const EdgeInsets.all(AppSpacing.xxs),
          backgroundColor: backgroundColor,
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: AppIcon(
              icon: visual.icon,
              size: AppSpacing.mdx,
              color: AppColorType.white,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.small(
                visual.displayName,
                boldText: true,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              AppText.small(
                visual.description,
                colorType: AppColorType.textLight,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        AppText.medium(
          '${effect.remainingTurns} turn${effect.remainingTurns > 1 ? 's' : ''}',
          colorType: AppColorType.ternaryDeep,
          boldText: true,
        ),
      ],
    );
  }
}
