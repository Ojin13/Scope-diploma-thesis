import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_design/scope_design.dart';

class RemoveParentTaskModal {
  static Future<void> showRemoveParentConfirmationDialog(
    BuildContext context,
    Task task,
    VoidCallback onConfirmed,
  ) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Unlink parent task?',
        content: AppText.body(
          'This will unlink ${task.name} from its parent task "${task.parentTask?.name ?? ''}".',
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
            text: 'Remove',
            boldText: true,
            onPressed: () {
              context.pop(true);
            },
          ),
        ],
      ),
    );

    if ((confirmed ?? false) && context.mounted) {
      onConfirmed();
    }
  }
}
