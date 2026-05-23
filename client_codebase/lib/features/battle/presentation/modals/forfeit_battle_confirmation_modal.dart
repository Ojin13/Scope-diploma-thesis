import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_design/scope_design.dart';

// Confirmation modal shown when the player taps the cancel/forfeit button during an active
// battle. Returns true if the player confirms forfeiting.
class ForfeitBattleConfirmationModal extends StatelessWidget {
  const ForfeitBattleConfirmationModal({super.key});

  static Future<bool> show() async {
    final result = await ModalService.showModal<bool>(
      modal: const ForfeitBattleConfirmationModal(),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return BaseModal(
      title: 'Forfeit Battle?',
      showCloseButton: false,
      content: AppText.body(
        'Are you sure you want to leave? '
        'The battle will be lost and no rewards will be earned.',
        colorType: AppColorType.textPrimary,
      ),
      actions: [
        AppButton.text(
          text: 'Cancel',
          onPressed: () => context.pop(false),
        ),
        AppButton.text(
          text: 'Give Up',
          textColor: AppColorType.error,
          boldText: true,
          onPressed: () => context.pop(true),
        ),
      ],
    );
  }
}
