import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class ChangeDeadlineConfirmationModal {
  static Future<void> showConfirmationDialog(
    BuildContext context,
    Task task,
    DateTime newDate,
    VoidCallback onConfirmed,
  ) async {
    final hasSubtasks = task.subTasks.isNotEmpty;
    final numberOfSubtasks = task.totalDescendantCount;

    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Change deadline?',
        content: AppText.body(
          hasSubtasks
              ? "This will also update the deadline for $numberOfSubtasks subtask${numberOfSubtasks > 1 ? 's' : ''}."
              : 'Change the deadline for this task?',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(text: 'Cancel', onPressed: () => context.pop(false)),
          AppButton.text(
            text: 'Confirm',
            boldText: true,
            onPressed: () => context.pop(true),
          ),
        ],
      ),
    );

    if ((confirmed ?? false) && context.mounted) {
      onConfirmed();
    }
  }
}
