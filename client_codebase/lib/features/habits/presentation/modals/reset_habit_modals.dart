import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class ResetHabitModal {
  static Future<void> showResetHabitConfirmationDialog(
    BuildContext context,
    Habit habit,
    VoidCallback onConfirmed,
  ) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Start fresh?',
        content: AppText.body(
          'You can delete all completion logs for the habit and start with a clean slate. This action cannot be undone. Are you sure you want to proceed?',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () {
              context.pop(false);
            },
          ),
          AppButton.text(
            text: 'Proceed with reset',
            boldText: true,
            onPressed: () {
              context.pop(true);
            },
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      await Future<void>.delayed(const Duration(seconds: 1));
      if (context.mounted) {
        // Wait 1s and show another confirmation dialog
        final confirmedConfirmation = await ModalService.showModal<bool>(
          modal: BaseModal(
            showCloseButton: false,
            title: 'Are you sure? This action cannot be undone.',
            content: AppText.body(
              'Deleting all logs is permanent and cannot be undone. Please confirm that you want to delete all completion logs for this habit.',
              colorType: AppColorType.textDark,
            ),
            actions: [
              AppButton.text(
                text: 'Cancel',
                onPressed: () {
                  context.pop(false);
                },
              ),
              AppButton.text(
                text: 'Delete all logs',
                boldText: true,
                onPressed: () {
                  context.pop(true);
                },
              ),
            ],
          ),
        );

        if ((confirmedConfirmation ?? false) && context.mounted) {
          onConfirmed();
        }
      }
    }
  }
}
