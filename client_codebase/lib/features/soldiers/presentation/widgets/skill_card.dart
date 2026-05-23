import 'package:flutter/material.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/soldiers/presentation/widgets/skill_detail_sheet.dart';
import 'package:scope_design/scope_design.dart';

class SkillCard extends StatelessWidget {
  const SkillCard({required this.skill, super.key});

  final SkillDefinition skill;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.sm),
      backgroundColor: AppColorType.container,
      onTap: () => _openSkillDetails(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSkillImage(),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.xs),
                AppText.body(
                  skill.name,
                  boldText: true,
                  fontFamily: AppFontFamily.eightBitDragon,
                ),
                const SizedBox(height: AppSpacing.xs),
                AppText.medium(
                  skill.description,
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openSkillDetails(BuildContext context) async {
    await BottomSheetService.showBottomSheet<void>(
      scrollableContent: true,
      sheetExtend: 0.75,
      child: SkillDetailSheet(skill: skill),
    );
  }

  Widget _buildSkillImage() {
    return AppImage.asset(
      assetPath: skill.imagePath,
      width: 60,
      height: 60,
      fit: BoxFit.cover,
      customRadius: AppRadius.smallRadius,
    );
  }
}
