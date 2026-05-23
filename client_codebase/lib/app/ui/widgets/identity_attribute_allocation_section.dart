import 'package:flutter/material.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

typedef OnModifyIdentityAttribute =
    void Function(IdentityAttributes statType, int delta);

class IdentityAttributeAllocationSection extends StatelessWidget {
  const IdentityAttributeAllocationSection({
    required this.persistedStats,
    required this.pendingStats,
    required this.availableSkillPoints,
    required this.maxStatValue,
    required this.onModifyStat,
    this.hasPendingChanges = false,
    this.onApplyStats,
    super.key,
  });

  final IdentityAttributesContainer persistedStats;
  final IdentityAttributesContainer pendingStats;
  final int availableSkillPoints;
  final int maxStatValue;
  final OnModifyIdentityAttribute onModifyStat;
  final bool hasPendingChanges;
  final VoidCallback? onApplyStats;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppText.body(
              'Attributes',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
          ],
        ),
        const SizedBox(width: AppSpacing.sm),
        AppText.medium(
          'Attributes determine the base value of your game stats. You can increase your attributes by leveling-up.',
          colorType: AppColorType.textDark,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Column(
            children: [
              for (
                var index = 0;
                index < IdentityAttributes.values.length;
                index++
              ) ...[
                _buildStatRow(IdentityAttributes.values[index]),
                if (index < IdentityAttributes.values.length - 1)
                  const SizedBox(height: AppSpacing.sm),
              ],

              if (availableSkillPoints > 0 || hasPendingChanges) ...[
                const SizedBox(height: AppSpacing.sm),
                const Divider(),
                _buildRemainingPoints(),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRemainingPoints() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.star_rounded,
              color: AppColorType.ternary,
              size: AppSpacing.mdx,
            ),
            const SizedBox(width: AppSpacing.sm),
            AppText.medium(
              'Available Skill Points: ',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ],
        ),
        Row(
          children: [
            AppText.body(
              '$availableSkillPoints',
              boldText: true,
              colorType: AppColorType.ternary,
            ),
            const SizedBox(width: AppSpacing.md),
            AppButton.smallPrimary(
              text: 'Apply',
              smallText: true,
              onPressed: onApplyStats!,
              icon: Icons.check_rounded,
              disabled: !(hasPendingChanges && onApplyStats != null),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatRow(IdentityAttributes statType) {
    final dbValue = persistedStats.valueOf(statType);
    final pendingValue = pendingStats.valueOf(statType);
    final displayedValue = dbValue + pendingValue;
    final minValue = dbValue;
    final maxValue = availableSkillPoints > 0
        ? (displayedValue + availableSkillPoints).clamp(0, maxStatValue)
        : displayedValue;
    return Row(
      children: [
        AppIcon(
          icon: statType.icon,
          color: AppColorType.textLight,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: AppText.body(statType.displayName, boldText: true),
        ),
        SizedBox(
          width: 140,
          child: AppNumberInput(
            initialValue: displayedValue,
            minValue: minValue,
            maxValue: maxValue,
            onChanged: (newValue) {
              final delta = newValue - displayedValue;
              if (delta != 0) {
                onModifyStat(statType, delta);
              }
            },
          ),
        ),
      ],
    );
  }
}
