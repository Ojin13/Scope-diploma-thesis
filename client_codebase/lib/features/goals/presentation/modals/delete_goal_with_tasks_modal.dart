import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class DeleteGoalWithTasksModal {
  // true deletes tasks too, false keeps them, null cancels
  static Future<bool?> show(BuildContext context, Goal goal) async {
    final taskCount = goal.activeTaskCountInTree;

    return showDialog<bool>(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) {
        return BaseModal(
          showCloseButton: false,
          title: 'Delete Goal',
          content: AppText.body(
            'This goal has $taskCount connected task${taskCount == 1 ? '' : 's'}. '
            'Do you also want to delete those tasks?',
            colorType: AppColorType.textDark,
          ),
          actions: [
            AppButton.text(
              text: 'Keep Tasks',
              onPressed: () => dialogContext.pop(false),
            ),
            AppButton.text(
              text: 'Delete Tasks',
              boldText: true,
              textColor: AppColorType.errorLight,
              onPressed: () => dialogContext.pop(true),
            ),
          ],
        );
      },
    );
  }
}
