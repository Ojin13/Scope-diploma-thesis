import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_completion_dto.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope/features/tasks/presentation/pages/task_detail/task_detail.dart';
import 'package:scope/features/tasks/presentation/widgets/task_checkbox.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// read only detail for tasks cloned from a premade template.
// user can still toggle completion, everything else is static.
class TaskDetailPremade extends StatelessWidget {
  const TaskDetailPremade({required this.task, super.key});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final activeSubTasks = task.subTasks.where((t) => !t.isDeleted).toList();
    final hasSubTasks = activeSubTasks.isNotEmpty;
    final hasParentTask = task.parentTask != null;

    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopMetaRow(),
          _buildTitle(),
          const SizedBox(height: AppSpacing.sm),
          _buildDescription(),
          const SizedBox(height: AppSpacing.md),
          _buildCompletionButton(context),
          if (hasSubTasks) ...[
            const SizedBox(height: AppSpacing.xs),
            _buildSubTasksSection(activeSubTasks),
          ],
          if (hasParentTask) ...[
            const SizedBox(height: AppSpacing.md),
            _buildParentTaskSection(context),
          ],
          const SizedBox(height: AppSpacing.lg),
          _buildLinkedGoalSection(context),
          const SizedBox(height: AppSpacing.lg),
          _buildDeadlineSection(),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }

  Widget _buildTopMetaRow() {
    return Row(
      children: [
        AppChip(
          color: task.isMissed ? AppColorType.errorLight : AppColorType.primary,
          label: task.timePeriod.timeValue.toReadableDateByTimePeriodType(
            task.timePeriod.timePeriodType,
            showWeekNumber:
                task.timePeriod.timePeriodType == TimePeriodType.week,
          ),
        ),
        const SizedBox(width: AppSpacing.smx),
        AppChip(
          color: AppColorType.textLight,
          label: '${task.timePeriod.timePeriodType.name.capitalize()} task',
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: AppText.title(
        task.name.isEmpty ? 'Untitled task' : task.name,
      ),
    );
  }

  Widget _buildCompletionButton(BuildContext context) {
    return Column(
      children: [
        AppButton.largePrimary(
          fullWidth: true,
          text: task.isCompleted ? 'Task Completed' : 'Complete task',
          backgroundColor: task.isCompleted
              ? AppColorType.secondaryTransparent
              : AppColorType.transparent,
          showBorder: !task.isCompleted,
          borderColor: AppColorType.containerDecoration,
          overlayColor: task.isCompleted
              ? AppColorType.secondary
              : AppColorType.containerDecoration,
          borderWidth: 2,
          textColor: task.isCompleted
              ? AppColorType.secondary
              : AppColorType.textLight,
          iconColor: task.isCompleted
              ? AppColorType.secondary
              : AppColorType.textLight,
          icon: task.isCompleted ? Icons.check_rounded : null,
          iconPadding: const EdgeInsetsGeometry.only(right: AppSpacing.xs),
          onPressed: () {
            context.read<TasksBloc>().add(
              TasksBlocEvent.triggerTaskCompletion(
                TaskCompletionDto(
                  completeSubtasks: false,
                  isCompleted: !task.isCompleted,
                  originalTask: task,
                ),
              ),
            );
          },
        ),

        if (task.premadeTaskId != null) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.small(
            'This task was created from a premade template, so only completion can be edited.',
            colorType: AppColorType.textLight,
          ),

          const SizedBox(height: AppSpacing.sm),

          const Divider(
            thickness: 0,
          ),
        ],
      ],
    );
  }

  Widget _buildDescription() {
    if (task.description.trim().isEmpty) {
      return AppText.medium(
        'No description',
        colorType: AppColorType.textLight,
      );
    }
    return AppText.medium(
      task.description,
      colorType: AppColorType.textPrimary,
    );
  }

  Widget _buildSubTasksSection(List<Task> subTasks) {
    return AppDropdown(
      dropdownTitle: 'Sub-tasks',
      leftIcon: Icons.list_rounded,
      customLeading: AppText.medium(
        '${subTasks.numberOfCompletedTasks} / ${subTasks.length}',
        colorType: AppColorType.textLight,
      ),
      children: [
        AppContainer(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            children: [
              for (final subTask in subTasks) _PremadeSubTaskRow(task: subTask),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildParentTaskSection(BuildContext context) {
    final parentTask = task.parentTask!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(
          title: 'Parent task',
          icon: Icons.link_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainer(
          onTap: () {
            BottomSheetService.showBottomSheet<void>(
              scrollableContent: true,
              sheetExtend: 0.85,
              child: TaskDetail(taskId: parentTask.id),
            );
          },
          width: double.infinity,
          backgroundColor: AppColorType.secondaryTransparent,
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: AppText.medium(
            parentTask.name.removeNewLines(),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildLinkedGoalSection(BuildContext context) {
    return BlocBuilder<GoalBloc, GoalBlocState>(
      builder: (context, goalState) {
        Goal? linkedGoal;
        if (task.linkedGoal != null) {
          linkedGoal = goalState.allGoals
              .where((g) => g.id == task.linkedGoal!.id)
              .firstOrNull;
        }
        // walk past day container sub-goals to the week the user sees as the goal
        final navigationGoal = linkedGoal?.navigableGoal;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'Linked Goal',
              icon: Icons.flag_rounded,
            ),
            const SizedBox(height: AppSpacing.sm),
            if (navigationGoal != null)
              AppContainer(
                onTap: () {
                  // close the sheet first, then push goal detail as a normal route
                  Navigator.of(context, rootNavigator: true).pop();
                  GoalDetailRoute(
                    goalId: navigationGoal.id,
                  ).push<void>(context);
                },
                width: double.infinity,
                backgroundColor: AppColorType.transparent,
                showBorder: true,
                borderWidth: 1,
                borderColor: AppColorType.containerDecoration,
                padding: const EdgeInsets.all(AppSpacing.smx),
                child: Row(
                  children: [
                    Expanded(
                      child: AppText.medium(
                        navigationGoal.displayName.removeNewLines(),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    const SizedBox(width: AppSpacing.sm),
                    const AppIcon(
                      icon: Icons.chevron_right_rounded,
                      size: AppSpacing.md,
                      color: AppColorType.textLight,
                    ),
                  ],
                ),
              )
            else
              AppText.body(
                'This task is not linked to any goal.',
                colorType: AppColorType.textLight,
              ),
          ],
        );
      },
    );
  }

  Widget _buildDeadlineSection() {
    final daysUntil = task.taskDeadline.daysUntil();
    final daysAbs = daysUntil.abs();
    final daysLabel =
        '$daysAbs day${[0, 1].contains(daysUntil) ? '' : 's'} '
        '${daysUntil >= 0 ? 'left' : 'ago'}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(
          title: 'Deadline',
          icon: Icons.calendar_today_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainer(
          backgroundColor: AppColorType.container,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.smx,
          ),
          child: Row(
            children: [
              AppText.medium(
                task.taskDeadline.toReadableDate(),
                colorType: AppColorType.textPrimary,
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: AppText.medium(
                  daysLabel,
                  colorType: daysUntil >= 0
                      ? AppColorType.primary
                      : AppColorType.errorLight,
                  boldText: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PremadeSubTaskRow extends StatelessWidget {
  const _PremadeSubTaskRow({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () {
        BottomSheetService.showBottomSheet<void>(
          scrollableContent: true,
          sheetExtend: 0.85,
          child: TaskDetail(taskId: task.id),
        );
      },
      backgroundColor: AppColorType.inputColor,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: [
          TaskCheckbox(task: task),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: AppText.medium(
              task.name.removeNewLines(),
              overflow: TextOverflow.ellipsis,
              strikeThrough: task.isCompleted,
              colorType: task.isCompleted
                  ? AppColorType.textLight
                  : AppColorType.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
