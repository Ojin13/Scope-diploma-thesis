import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitSlotLimitModal {
  static Future<void> show({
    required int currentCount,
    required int maxSlots,
    required int currentLevel,
    required int nextUnlockLevel,
  }) async {
    await ModalService.showModal<void>(
      modal: _HabitSlotLimitModalContent(
        currentCount: currentCount,
        maxSlots: maxSlots,
        currentLevel: currentLevel,
        nextUnlockLevel: nextUnlockLevel,
      ),
    );
  }
}

class _HabitSlotLimitModalContent extends StatelessWidget {
  const _HabitSlotLimitModalContent({
    required this.currentCount,
    required this.maxSlots,
    required this.currentLevel,
    required this.nextUnlockLevel,
  });

  final int currentCount;
  final int maxSlots;
  final int currentLevel;
  final int nextUnlockLevel;

  @override
  Widget build(BuildContext context) {
    return BaseModal(
      showCloseButton: false,
      title: 'Habit Limit Reached',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.body(
            'You have reached your maximum of $maxSlots habits at Level $currentLevel.',
            colorType: AppColorType.textDark,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.body(
            'Reach Level $nextUnlockLevel to unlock more habit slots.',
            colorType: AppColorType.textLight,
          ),
        ],
      ),
      actions: [
        AppButton.largePrimary(
          text: 'Got it',
          onPressed: () {
            context.pop();
          },
        ),
      ],
    );
  }
}
