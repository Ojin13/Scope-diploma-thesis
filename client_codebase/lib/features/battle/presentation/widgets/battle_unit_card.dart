import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/presentation/helpers/effect_visual_helper.dart';
import 'package:scope/features/battle/presentation/models/battle_damage_info.dart';
import 'package:scope_design/scope_design.dart';

// Displays a single battle unit: name, HP bar, effect badges, and damage text. During
// awaiting input, valid targets show a highlighted border. Tappable when onTap is non-null
// (valid target selection).
class BattleUnitCard extends StatelessWidget {
  const BattleUnitCard({
    required this.unit,
    this.isValidTarget = false,
    this.isActiveUnit = false,
    this.damageInfo,
    this.onTap,
    super.key,
  });

  final BattleUnit unit;
  final bool isValidTarget;
  final bool isActiveUnit;
  final BattleDamageInfo? damageInfo;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    if (!unit.isAlive) {
      return _DeadUnitCard(unit: unit);
    }

    return AppContainer(
      showBorder: true,
      borderColor: isActiveUnit
          ? AppColorType.ternary
          : isValidTarget
          ? AppColorType.primary
          : AppColorType.containerDecoration,
      borderWidth: isActiveUnit || isValidTarget ? 2 : 1,
      backgroundColor: isValidTarget
          ? AppColorType.primaryTransparent
          : AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.sm),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText.small(
            unit.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            boldText: isActiveUnit,
          ),
          const SizedBox(height: AppSpacing.xs),
          _HpBar(currentHp: unit.currentHp, maxHp: unit.maxHp),
          const SizedBox(height: AppSpacing.xxs),
          AppText.mini(
            '${unit.currentHp}/${unit.maxHp}',
            colorType: AppColorType.textLight,
          ),
          if (unit.isPlayer && unit.sourceType == BattleUnitType.soldier) ...[
            const SizedBox(height: AppSpacing.xxs),
            _ChargePips(
              currentCharges: unit.currentCharges,
              maxCharges: unit.maxCharges,
            ),
          ],
          if (unit.activeEffects.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xxs),
            _EffectBadges(effects: unit.activeEffects),
          ],
          if (damageInfo != null) ...[
            const SizedBox(height: AppSpacing.xs),
            _DamageText(info: damageInfo!),
          ],
        ],
      ),
    );
  }
}

class _DeadUnitCard extends StatelessWidget {
  const _DeadUnitCard({required this.unit});

  final BattleUnit unit;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.4,
      child: AppContainer(
        showBorder: true,
        borderColor: AppColorType.containerDecoration,
        backgroundColor: AppColorType.containerDark,
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText.small(
              unit.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              colorType: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.xs),
            _HpBar(currentHp: 0, maxHp: unit.maxHp),
            const SizedBox(height: AppSpacing.xxs),
            AppText.mini('Defeated', colorType: AppColorType.error),
          ],
        ),
      ),
    );
  }
}

class _HpBar extends StatelessWidget {
  const _HpBar({required this.currentHp, required this.maxHp});

  final int currentHp;
  final int maxHp;

  @override
  Widget build(BuildContext context) {
    final fraction = maxHp > 0 ? (currentHp / maxHp).clamp(0.0, 1.0) : 0.0;
    final colorType = fraction > 0.5
        ? AppColorType.progressGreen
        : fraction > 0.25
        ? AppColorType.progressYellow
        : AppColorType.progressRed;

    final appColors = Theme.of(context).extension<AppColors>();
    final barColor = appColors?.getColor(colorType) ?? Colors.green;
    final trackColor =
        appColors?.getColor(AppColorType.containerDark) ?? Colors.grey;

    return SizedBox(
      height: 6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
        child: LinearProgressIndicator(
          value: fraction,
          backgroundColor: trackColor,
          valueColor: AlwaysStoppedAnimation(barColor),
        ),
      ),
    );
  }
}

class _EffectBadges extends StatelessWidget {
  const _EffectBadges({required this.effects});

  final List<ActiveEffect> effects;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 3,
      runSpacing: 2,
      children: effects.map((effect) {
        final colorType = effect.category == EffectCategory.buff
            ? AppColorType.primaryDeep
            : AppColorType.error;

        final appColors = Theme.of(context).extension<AppColors>();
        final backgroundColor = appColors?.getColor(colorType) ?? Colors.green;
        final visual = resolveEffectVisual(effect);

        return Tooltip(
          message: '${visual.displayName} (${effect.remainingTurns}t)',
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: backgroundColor,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              visual.icon,
              size: 10,
              color: Colors.white,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _DamageText extends StatelessWidget {
  const _DamageText({required this.info});

  final BattleDamageInfo info;

  @override
  Widget build(BuildContext context) {
    if (info.isPurified) {
      return AppText.small(
        'PURIFIED',
        colorType: AppColorType.progressGreen,
        boldText: true,
      );
    }

    if (info.isSkipped) {
      return AppText.small(
        'SKIPPED',
        colorType: AppColorType.ternary,
        boldText: true,
      );
    }

    if (info.wasDodged) {
      return AppText.small(
        'MISS',
        colorType: AppColorType.textLight,
        boldText: true,
      );
    }

    if (info.wasParried) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText.small(
            'PARRIED',
            colorType: AppColorType.primary,
            boldText: true,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Image.asset(
            'lib/app/assets/images/decorations/shield.png',
            width: 28,
            height: 28,
          ),
        ],
      );
    }

    if (info.isHeal) {
      return AppText.small(
        '+${info.damage}',
        colorType: AppColorType.progressGreen,
        boldText: true,
      );
    }

    return AppText.small(
      info.isCritical ? '-${info.damage} CRIT!' : '-${info.damage}',
      colorType: info.isCritical ? AppColorType.ternary : AppColorType.error,
      boldText: true,
    );
  }
}

class _ChargePips extends StatelessWidget {
  const _ChargePips({
    required this.currentCharges,
    required this.maxCharges,
  });

  final int currentCharges;
  final int maxCharges;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();
    final filledColor =
        appColors?.getColor(AppColorType.primary) ?? Colors.blue;
    final emptyColor =
        appColors?.getColor(AppColorType.containerDark) ?? Colors.grey;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(BattleConstants.maxCharges, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: index < currentCharges ? filledColor : emptyColor,
              shape: BoxShape.circle,
            ),
          ),
        );
      }),
    );
  }
}
