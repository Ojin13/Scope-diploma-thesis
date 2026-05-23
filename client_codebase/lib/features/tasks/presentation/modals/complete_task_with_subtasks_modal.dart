import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class CompleteTaskWithSubtasksModal {
  // true means complete with subtasks, false means just this task, null means cancelled
  static Future<bool?> showCompleteTaskWithSubtasksDialog(
    BuildContext context,
    Task task,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) {
        return BaseModal(
          showCloseButton: false,
          title: 'Complete also subtasks?',
          content: AppText.body(
            "This task has ${task.subTasks.length} subtask${task.subTasks.length == 1 ? '' : 's'}. Do you want to also complete all subtasks or only this single task?",
            colorType: AppColorType.textDark,
          ),
          actions: [
            AppButton.text(
              text: 'Only this Task',
              onPressed: () {
                dialogContext.pop(false);
              },
            ),
            AppButton.text(
              text: 'Complete Subtasks',
              boldText: true,
              onPressed: () {
                dialogContext.pop(true);
              },
            ),
          ],
        );
      },
    );

    return result;
  }
}
