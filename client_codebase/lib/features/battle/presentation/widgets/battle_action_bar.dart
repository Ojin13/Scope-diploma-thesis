import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/presentation/helpers/skill_display_helper.dart';
import 'package:scope/features/battle/presentation/widgets/action_slot.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// 6-slot action bar for skill selection during player turns. Slots 1-4 map to the active
// unit's class skills (ordered by level). Slot 5 is "Change Position" (swap mode). Slot 6 is
// "Skip" (voluntarily end turn).
class BattleActionBar extends StatelessWidget {
  const BattleActionBar({
    required this.activeUnit,
    required this.availableSkills,
    required this.onSkillSelected,
    required this.onSkillCancelled,
    this.onSwapToggled,
    this.onSkillConfirmed,
    this.onSkipToggled,
    this.onSkipConfirmed,
    this.selectedSkillId,
    this.isSwapMode = false,
    this.hasSwapTargets = false,
    this.skillPendingConfirmation = false,
    this.isSkipSelected = false,
    this.isViewOnly = false,
    this.extraBottomPadding = 0,
    super.key,
  });

  final BattleUnit activeUnit;
  final List<SkillDefinition> availableSkills;
  final String? selectedSkillId;
  final bool isSwapMode;
  final bool hasSwapTargets;
  final bool skillPendingConfirmation;
  final bool isSkipSelected;
  final bool isViewOnly;

  final double extraBottomPadding;
  final void Function(String skillId) onSkillSelected;
  final VoidCallback onSkillCancelled;
  final VoidCallback? onSwapToggled;
  final VoidCallback? onSkillConfirmed;
  final VoidCallback? onSkipToggled;
  final VoidCallback? onSkipConfirmed;

  @override
  Widget build(BuildContext context) {
    final classSkills = availableSkills;

    final selectedSkill = selectedSkillId != null
        ? availableSkills.cast<SkillDefinition?>().firstWhere(
            (s) => s!.id == selectedSkillId,
            orElse: () => null,
          )
        : null;

    return AppContainer(
      roundTL: false,
      roundTR: false,
      backgroundColor: AppColorType.containerHeader,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm + extraBottomPadding,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSkillPointsBar(context: context),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ...List.generate(classSkills.length, (index) {
                final skill = classSkills[index];
                final isSelected = skill.id == selectedSkillId;

                return ActionSlot(
                  label: skill.name,
                  imagePath: skill.imagePath,
                  chargeCost: skill.chargeCost,
                  isUsable: activeUnit.currentCharges >= skill.chargeCost,
                  allowTapWhenUnusable: true,
                  isSelected: isSelected,
                  onTap: () {
                    // In view-only mode the selection is the inspected unit's skill preview; the Bloc handler
                    // toggles it on same-id taps, so we must not fire the active-unit skillCancelled event
                    // (which would reset focus back to the active unit).
                    if (isSelected && !isViewOnly) {
                      onSkillCancelled();
                    } else {
                      onSkillSelected(skill.id);
                    }
                  },
                );
              }),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          _SkillInfoArea(
            selectedSkill: selectedSkill,
            currentCharges: activeUnit.currentCharges,
            isSwapMode: isSwapMode,
            isSkipSelected: isSkipSelected,
            skillPendingConfirmation: skillPendingConfirmation,
            isViewOnly: isViewOnly,
            onSkillConfirmed: onSkillConfirmed ?? () {},
            onSkipConfirmed: onSkipConfirmed ?? () {},
          ),

          if (!isViewOnly) ...[
            const SizedBox(height: AppSpacing.sm),
            _buildMetaActions(),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
    );
  }

  Widget _buildMetaActions() {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xxs,
            ),
            child: ActionSlot(
              label: 'Swap',
              icon: Icons.swap_horiz,
              isUsable: hasSwapTargets,
              isSelected: isSwapMode,
              onTap: hasSwapTargets && onSwapToggled != null
                  ? onSwapToggled
                  : null,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xxs,
            ),
            child: ActionSlot(
              label: 'Skip',
              icon: Icons.skip_next,
              isUsable: true,
              isSelected: isSkipSelected,
              onTap: onSkipToggled,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillPointsBar({required BuildContext context}) {
    final appColors = Theme.of(context).extension<AppColors>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.flash_on,
              size: 16,
              color: AppColorType.primary,
            ),
            const SizedBox(width: AppSpacing.xxs),
            AppText.medium(
              'Skill Points: ${activeUnit.currentCharges} / ${activeUnit.maxCharges}',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        AppContainer(
          customRadius: 2,
          padding: const EdgeInsets.all(AppSpacing.xs),
          backgroundColor: AppColorType.inputColor,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < activeUnit.maxCharges; i++) ...[
                AppContainer(
                  customRadius: 2,
                  margin: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xxs,
                  ),
                  borderColor: i < activeUnit.currentCharges
                      ? AppColorType.primary
                      : AppColorType.containerDecoration,
                  showBorder: true,
                  backgroundColor: i < activeUnit.currentCharges
                      ? AppColorType.primaryDark
                      : AppColorType.black,
                  width: 24,
                  height: 20,
                ),
                if (i != activeUnit.maxCharges - 1) ...[
                  Expanded(
                    child: Divider(
                      color: appColors!.getColor(
                        AppColorType.containerDecoration,
                      ),
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SkillInfoArea extends StatelessWidget {
  const _SkillInfoArea({
    required this.selectedSkill,
    required this.currentCharges,
    required this.isSwapMode,
    required this.isSkipSelected,
    required this.skillPendingConfirmation,
    required this.isViewOnly,
    required this.onSkillConfirmed,
    required this.onSkipConfirmed,
  });

  final SkillDefinition? selectedSkill;
  final int currentCharges;
  final bool isSwapMode;
  final bool isSkipSelected;
  final bool skillPendingConfirmation;
  final bool isViewOnly;
  final VoidCallback onSkillConfirmed;
  final VoidCallback onSkipConfirmed;

  @override
  Widget build(BuildContext context) {
    final targetLabel = selectedSkill != null
        ? SkillDisplayHelper.targetScopeLabel(selectedSkill!.targetScope)
        : null;

    if (selectedSkill != null) {
      return _buildActionMeta(
        title: selectedSkill!.name,
        description: '${selectedSkill!.description} (target: $targetLabel)',
        neededCharges: selectedSkill!.chargeCost,
        buttonText: 'Perform Action',
        canPerform: currentCharges >= selectedSkill!.chargeCost,
        onConfirm: onSkillConfirmed,
      );
    }

    if (isSwapMode) {
      return _buildActionMeta(
        title: 'Change Position',
        description: 'Swap position with an ally next to you',
        neededCharges: 0,
        buttonText: 'Select Swap Target',
        canPerform: true,
        onConfirm: () {},
      );
    }

    if (isSkipSelected) {
      return _buildActionMeta(
        title: 'Skip Turn',
        description: 'End your turn without performing any action',
        neededCharges: 0,
        buttonText: 'Confirm Turn Skip',
        canPerform: true,
        onConfirm: onSkipConfirmed,
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildActionMeta({
    required String title,
    required String description,
    required int neededCharges,
    required bool canPerform,
    required String buttonText,
    required VoidCallback onConfirm,
  }) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppText.body(
                title,
                boldText: true,
                bigBody: true,
                fontFamily: AppFontFamily.eightBitDragon,
              ),

              const SizedBox(width: AppSpacing.sm),

              if (neededCharges > 1) ...[
                Row(
                  children: [
                    AppIcon(
                      icon: Icons.flash_on,
                      size: 16,
                      color: canPerform
                          ? AppColorType.primary
                          : AppColorType.errorLight,
                    ),
                    AppText.medium(
                      neededCharges.toString(),
                      colorType: canPerform
                          ? AppColorType.primary
                          : AppColorType.errorLight,
                      boldText: true,
                    ),

                    if (!canPerform) ...[
                      AppText.small(
                        ' (not enough charges)',
                        colorType: AppColorType.errorLight,
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),

          const SizedBox(height: AppSpacing.xxs),
          AppText.body(
            description,
            colorType: AppColorType.textLight,
          ),

          if (!isViewOnly) ...[
            const Divider(),
            if (skillPendingConfirmation || isSkipSelected) ...[
              Center(
                child: AppButton.largePrimary(
                  fullWidth: true,
                  text: buttonText,
                  onPressed: onConfirm,
                  disabled: !canPerform,
                ),
              ),
            ] else ...[
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.md,
                  ),
                  child: AppText.body(
                    isSwapMode
                        ? 'Select an ally to swap with'
                        : canPerform
                        ? 'Select target for this skill'
                        : 'Not enough charges',
                    colorType: canPerform
                        ? AppColorType.textLight
                        : AppColorType.textDark,
                    boldText: true,
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
