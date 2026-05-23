import 'package:flutter/material.dart';
import 'package:scope/features/profile/presentation/models/stat_zone_info.dart';
import 'package:scope/features/profile/presentation/widgets/stat_zone_bar.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stat_type.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class RealLifeStatExpansionList extends StatelessWidget {
  const RealLifeStatExpansionList({required this.realLifeStats, super.key});

  final RealLifeStats realLifeStats;

  @override
  Widget build(BuildContext context) {
    final zones = StatZoneInfo.fromRealLifeStats(realLifeStats);

    return AppContainer(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < zones.length; i++) ...[
            _StatDropdownTile(zone: zones[i]),
            if (i < zones.length - 1)
              Divider(
                height: 1,
                thickness: 0,
                indent: AppSpacing.xl,
                color:
                    Theme.of(
                      context,
                    ).extension<AppColors>()?.getColor(
                      AppColorType.containerDecoration,
                    ),
              ),
          ],
        ],
      ),
    );
  }
}

class _StatDropdownTile extends StatelessWidget {
  const _StatDropdownTile({required this.zone});

  final StatZoneInfo zone;

  RealLifeStatType get _statType => RealLifeStatType.values.firstWhere(
    (type) => type.displayName == zone.statName,
  );

  @override
  Widget build(BuildContext context) {
    final modifierColor = _modifierColorType;

    return AppDropdown(
      initiallyExpanded: false,
      leftIcon: _statType.icon,
      customTitleWidget: Row(
        children: [
          AppText.body(
            zone.statName,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: AppText.small(
              ' (${zone.statValue} ${_statType.shortName})',
              colorType: AppColorType.textLight,
            ),
          ),
        ],
      ),

      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StatZoneBar(statValue: zone.statValue),
            const SizedBox(height: AppSpacing.sm),
            AppText.medium(
              _statType.description,
              colorType: AppColorType.textLight,
            ),
            if (_statType.hasCombatEffect) ...[
              const SizedBox(height: AppSpacing.smx),
              Row(
                children: [
                  AppText.medium('Boosts and Debuffs:'),

                  const Spacer(),

                  if (_affectsText != null) ...[
                    AppText.medium(
                      _affectsText,
                      colorType: AppColorType.textLight,
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.xxs),
              if (!zone.hasCombatEffect || zone.isNeutral) ...[
                AppText.small(
                  'No current boost or debuff',
                  colorType: AppColorType.textDark,
                ),
              ] else ...[
                Row(
                  children: [
                    AppIcon(
                      icon: Icons.shield_rounded,
                      size: AppSpacing.md,
                      color: modifierColor,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: AppText.medium(
                        '${zone.combatEffect!}:',
                        colorType: modifierColor,
                      ),
                    ),
                    AppText.medium(
                      zone.modifierDisplay,
                      colorType: modifierColor,
                      boldText: true,
                    ),
                  ],
                ),
              ],
            ],
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ],
    );
  }

  AppColorType get _modifierColorType {
    if (zone.isPositive) {
      return AppColorType.primary;
    }
    if (zone.isNegative) {
      return AppColorType.progressRed;
    }
    return AppColorType.textLight;
  }

  String? get _affectsText {
    if (!_statType.hasCombatEffect) {
      return null;
    }
    return 'Affects ${_statType.combatEffect}';
  }
}
