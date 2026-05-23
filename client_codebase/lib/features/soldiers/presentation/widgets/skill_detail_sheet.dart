import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/presentation/helpers/skill_display_helper.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class SkillDetailSheet extends StatelessWidget {
  const SkillDetailSheet({required this.skill, super.key});

  final SkillDefinition skill;

  @override
  Widget build(BuildContext context) {
    final targetLabel = SkillDisplayHelper.targetScopeLabel(skill.targetScope);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Center(
          child: AppImage.asset(
            assetPath: skill.imagePath,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
            customRadius: AppRadius.baseRadius,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Center(
          child: AppText.title(
            skill.name,
            fontFamily: AppFontFamily.eightBitDragon,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.smx),
          backgroundColor: AppColorType.container,
          child: AppText.medium(
            skill.detailedDescription,
            colorType: AppColorType.textLight,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _buildStatChips(targetLabel),
      ],
    );
  }

  Widget _buildStatChips(String targetLabel) {
    final chips = <Widget>[
      _buildStatChip(
        icon: Icons.gps_fixed_rounded,
        label: 'Target',
        value: targetLabel,
      ),
    ];

    if (skill.hasCooldown) {
      chips.add(
        _buildStatChip(
          icon: Icons.hourglass_bottom_rounded,
          label: 'Cooldown',
          value:
              '${skill.cooldownTurns} ${skill.cooldownTurns == 1 ? 'turn' : 'turns'}',
        ),
      );
    }

    if (skill.costsCharges) {
      chips.add(
        _buildStatChip(
          icon: Icons.flash_on,
          label: 'Charges',
          value: '${skill.chargeCost}',
        ),
      );
    }

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: chips,
    );
  }

  Widget _buildStatChip({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return AppContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      backgroundColor: AppColorType.containerDark,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon: icon, size: 20, color: AppColorType.primary),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText.mini(
                label.toUpperCase(),
                colorType: AppColorType.textDark,
                boldText: true,
              ),
              AppText.medium(
                value,
                colorType: AppColorType.textPrimary,
                boldText: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
