import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_completion_dto.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope/features/tasks/presentation/modals/complete_task_with_subtasks_modal.dart';
import 'package:scope_design/scope_design.dart';

class TaskCheckbox extends StatelessWidget {
  const TaskCheckbox({
    required this.task,
    super.key,
    this.largeCheckbox = false,
  });
  final Task task;
  final bool largeCheckbox;

  @override
  Widget build(BuildContext context) {
    return AppCheckbox(
      value: task.isCompleted,
      largeCheckbox: largeCheckbox,
      onChanged: (value) async {
        final isCompleted = value ?? false;

        if (task.subTasks.isNotEmpty && isCompleted) {
          final completeSubtasks =
              await CompleteTaskWithSubtasksModal.showCompleteTaskWithSubtasksDialog(
                context,
                task,
              );

          if (completeSubtasks == null || !context.mounted) {
            return;
          }

          context.read<TasksBloc>().add(
            TasksBlocEvent.triggerTaskCompletion(
              TaskCompletionDto(
                completeSubtasks: completeSubtasks,
                isCompleted: isCompleted,
                originalTask: task,
              ),
            ),
          );
        } else {
          context.read<TasksBloc>().add(
            TasksBlocEvent.triggerTaskCompletion(
              TaskCompletionDto(
                completeSubtasks: false,
                isCompleted: isCompleted,
                originalTask: task,
              ),
            ),
          );
        }
      },
    );
  }
}
