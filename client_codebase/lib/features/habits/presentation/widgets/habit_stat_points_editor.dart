import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stat_type.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';
import 'package:scope_design/widgets/sections/app_section_header.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class _StatConfig {
  const _StatConfig({
    required this.statType,
    required this.fieldKey,
  });
  final RealLifeStatType statType;
  final String fieldKey;
}

// must be inside a ReactiveForm
// good habit: each stat 0+ and total at most 5, bad habit: each stat -10 to 0
class HabitStatPointsEditor extends StatelessWidget {
  HabitStatPointsEditor({
    required this.statStrengthFieldKey,
    required this.statIntelligenceFieldKey,
    required this.statSocialFieldKey,
    required this.statVitalityFieldKey,
    required this.statClarityFieldKey,
    required this.statCharismaFieldKey,
    required this.statWillpowerFieldKey,
    required this.isBadHabitFieldKey,
    super.key,
  }) : _stats = [
         _StatConfig(
           statType: RealLifeStatType.strength,
           fieldKey: statStrengthFieldKey,
         ),
         _StatConfig(
           statType: RealLifeStatType.intelligence,
           fieldKey: statIntelligenceFieldKey,
         ),
         _StatConfig(
           statType: RealLifeStatType.social,
           fieldKey: statSocialFieldKey,
         ),
         _StatConfig(
           statType: RealLifeStatType.vitality,
           fieldKey: statVitalityFieldKey,
         ),
         _StatConfig(
           statType: RealLifeStatType.clarity,
           fieldKey: statClarityFieldKey,
         ),
         _StatConfig(
           statType: RealLifeStatType.charisma,
           fieldKey: statCharismaFieldKey,
         ),
         _StatConfig(
           statType: RealLifeStatType.willpower,
           fieldKey: statWillpowerFieldKey,
         ),
       ];

  static const int _maxGoodHabitTotal = 5;
  static const int _minBadHabitStat = -10;

  final String statStrengthFieldKey;
  final String statIntelligenceFieldKey;
  final String statSocialFieldKey;
  final String statVitalityFieldKey;
  final String statClarityFieldKey;
  final String statCharismaFieldKey;
  final String statWillpowerFieldKey;
  final String isBadHabitFieldKey;
  final List<_StatConfig> _stats;

  int _getStatValue(FormGroup form, String fieldKey) {
    return form.control(fieldKey).value as int? ?? 0;
  }

  int _getTotalStatPoints(FormGroup form) {
    var total = 0;
    for (final stat in _stats) {
      total += _getStatValue(form, stat.fieldKey);
    }
    return total;
  }

  bool _isBadHabit(FormGroup form) =>
      form.control(isBadHabitFieldKey).value as bool? ?? false;

  int _getMaxValueForStat(FormGroup form, String fieldKey) {
    if (_isBadHabit(form)) return 0;
    final otherTotal =
        _getTotalStatPoints(form) - _getStatValue(form, fieldKey);
    final remaining = _maxGoodHabitTotal - otherTotal;
    return remaining.clamp(0, _maxGoodHabitTotal);
  }

  int _getMinValueForStat(FormGroup form) {
    if (_isBadHabit(form)) return _minBadHabitStat;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveFormConsumer(
      builder: (context, form, child) {
        final isBadHabit = _isBadHabit(form);
        final remaining = _maxGoodHabitTotal - _getTotalStatPoints(form);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'Stat Points',
              icon: Icons.stars_rounded,
            ),
            const SizedBox(height: AppSpacing.sm),
            _buildInfoCard(isBadHabit),
            const SizedBox(height: AppSpacing.sm),
            AppContainer(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Column(
                children: [
                  for (var index = 0; index < _stats.length; index++) ...[
                    _buildStatRow(form, _stats[index]),
                    if (index < _stats.length - 1)
                      const SizedBox(height: AppSpacing.sm),
                  ],
                  if (!isBadHabit) ...[
                    const SizedBox(height: AppSpacing.md),
                    _buildRemainingPoints(remaining),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInfoCard(bool isBadHabit) {
    return AppContainer(
      backgroundColor: AppColorType.primaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: AppIcon(
              icon: Icons.info_outline_rounded,
              color: AppColorType.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: AppText.medium(
              isBadHabit
                  ? 'Set negative stat impact (-10 to 0 per stat). These represent the harm of this bad habit when completed.'
                  : 'Distribute up to 5 stat points across stats. These are granted each time you complete this habit.',
              colorType: AppColorType.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(FormGroup form, _StatConfig stat) {
    final maxValue = _getMaxValueForStat(form, stat.fieldKey);
    final minValue = _getMinValueForStat(form);

    return Row(
      children: [
        AppIcon(icon: stat.statType.icon, color: AppColorType.textLight),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: AppText.body(stat.statType.displayName, boldText: true),
        ),
        SizedBox(
          width: 140,
          child: ReactiveAppNumberInput(
            formControlName: stat.fieldKey,
            minValue: minValue,
            maxValue: maxValue,
          ),
        ),
      ],
    );
  }

  Widget _buildRemainingPoints(int remaining) {
    final colorType = remaining > 0
        ? AppColorType.ternary
        : AppColorType.textDark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        AppText.medium(
          'Remaining: ',
          colorType: AppColorType.textDark,
        ),
        AppText.body(
          '$remaining / $_maxGoodHabitTotal',
          boldText: true,
          colorType: colorType,
        ),
      ],
    );
  }
}
