import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/delete_goal_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

Future<void> confirmAndDeleteGoal(BuildContext context, Goal goal) async {
  final proceed = await ModalService.showModal<bool>(
    modal: BaseModal(
      showCloseButton: false,
      title: 'Delete goal?',
      content: AppText.body(
        'Deleting this goal will permanently remove it along with all its '
        'progress and data. This action cannot be undone. Are you sure you '
        'want to proceed?',
        colorType: AppColorType.textDark,
      ),
      actions: [
        AppButton.text(
          text: 'Cancel',
          onPressed: () => context.pop(false),
        ),
        AppButton.text(
          text: 'Proceed with deletion',
          boldText: true,
          onPressed: () => context.pop(true),
        ),
      ],
    ),
  );

  if (proceed != true || !context.mounted) return;

  await Future<void>.delayed(const Duration(seconds: 1));
  if (!context.mounted) return;

  final confirmed = await ModalService.showModal<bool>(
    modal: BaseModal(
      showCloseButton: false,
      title: 'Are you sure? This action cannot be undone.',
      content: AppText.body(
        'Deleting this goal is permanent and cannot be undone. All data '
        'associated with this goal will be lost forever. Please confirm '
        'that you want to delete this goal.',
        colorType: AppColorType.textDark,
      ),
      actions: [
        AppButton.text(
          text: 'Cancel',
          onPressed: () => context.pop(false),
        ),
        AppButton.text(
          text: 'Delete goal',
          boldText: true,
          textColor: AppColorType.errorLight,
          onPressed: () => context.pop(true),
        ),
      ],
    ),
  );

  if (confirmed != true || !context.mounted) return;

  var deleteConnectedTasks = false;
  if (goal.hasAnyActiveTasksInTree) {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!context.mounted) return;
    final taskCount = goal.activeTaskCountInTree;
    final taskChoice = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'What about connected tasks?',
        content: AppText.body(
          'This goal has $taskCount connected '
          'task${taskCount == 1 ? '' : 's'}. '
          'Do you also want to delete those tasks?',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(
            text: 'Keep tasks',
            onPressed: () => context.pop(false),
          ),
          AppButton.text(
            text: 'Delete tasks',
            boldText: true,
            textColor: AppColorType.errorLight,
            onPressed: () => context.pop(true),
          ),
        ],
      ),
    );

    // dismiss cancels the whole deletion
    if (taskChoice == null || !context.mounted) return;
    deleteConnectedTasks = taskChoice;
  }

  context.read<GoalBloc>().add(
    GoalBlocEvent.deleteGoal(
      DeleteGoalDto(goal: goal, deleteConnectedTasks: deleteConnectedTasks),
    ),
  );

  if (context.mounted && context.canPop()) context.pop();
}
