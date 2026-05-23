import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_design/scope_design.dart';

class DeleteTaskModal {
  static Future<void> showDeleteTaskConfirmationDialog(
    BuildContext context,
    Task task,
    void Function({required bool deleteSubtasks}) onConfirmed,
  ) async {
    final deleteSubtasksNotifier = ValueNotifier<bool>(
      false,
    ); // Default to deleting subtasks
    final hasSubtasks = task.subTasks.isNotEmpty;

    final confirmed = await ModalService.showModal<bool>(
      modal: ValueListenableBuilder<bool>(
        valueListenable: deleteSubtasksNotifier,
        builder: (context, deleteSubtasks, _) {
          return BaseModal(
            showCloseButton: false,
            title: 'Delete task?',
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  'Deleting this task will permanently remove it and its data. This action cannot be undone.',
                  colorType: AppColorType.textDark,
                ),
                if (hasSubtasks) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppText.body(
                    "This task has ${task.subTasks.length} subtask${task.subTasks.length == 1 ? '' : 's'}. What would you like to do with them?",
                    colorType: AppColorType.textDark,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  RadioGroup<bool>(
                    groupValue: deleteSubtasks,
                    onChanged: (value) {
                      deleteSubtasksNotifier.value = value ?? false;
                    },
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppRadioListTile(label: 'Keep subtasks', value: false),
                        AppRadioListTile(
                          label: 'Delete with subtasks',
                          value: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              AppButton.text(
                text: 'Cancel',
                onPressed: () {
                  context.pop(false);
                },
              ),
              AppButton.text(
                text: 'Delete',
                boldText: true,
                onPressed: () {
                  context.pop(true);
                },
              ),
            ],
          );
        },
      ),
    );

    if ((confirmed ?? false) && context.mounted) {
      onConfirmed(deleteSubtasks: deleteSubtasksNotifier.value);
    }
  }
}
