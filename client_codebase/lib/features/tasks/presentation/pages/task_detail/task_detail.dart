import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/app/services/date_picker_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/link_task_to_goal_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_parent_task_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_task_deadline_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/delete_task_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_modification_dto.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope/features/tasks/presentation/modals/change_deadline_confirmation_modal.dart';
import 'package:scope/features/tasks/presentation/modals/delete_task_modal.dart';
import 'package:scope/features/tasks/presentation/modals/remove_parent_task_modal.dart';
import 'package:scope/features/tasks/presentation/pages/task_detail/task_detail_premade.dart';
import 'package:scope/features/tasks/presentation/pages/task_search/task_search_page.dart';
import 'package:scope/features/tasks/presentation/widgets/task_checkbox.dart';
import 'package:scope/features/tasks/presentation/widgets/task_list_with_creator.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/context_menu/app_context_menu_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class TaskDetail extends StatelessWidget {
  const TaskDetail({required this.taskId, super.key});
  final String taskId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasksBloc, TasksBlocState>(
      builder: (context, state) {
        Task? task;
        try {
          task = state.allTasks.firstWhere(
            (task) => task.id == taskId,
            orElse: () => throw Exception('Task not found'),
          );
        } on Exception catch (_) {
          if (context.canPop()) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.pop();
            });
          }

          return const Center(child: Text('Task not found'));
        }

        // premade clones are read only, use the dedicated variant
        if (task.premadeTaskId != null) {
          return TaskDetailPremade(task: task);
        }

        return SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopMetaRow(task, context),
              _TaskHeaderEditor(task: task),
              const SizedBox(height: AppSpacing.xs),
              _buildSubTasksSection(task, context),

              const SizedBox(height: AppSpacing.md),

              _buildParentTaskSection(task, context),

              const SizedBox(height: AppSpacing.xl),

              if (task.linkedGoal != null) ...[
                _buildLinkedGoalSection(task, context),
                const SizedBox(height: AppSpacing.xl),
              ],

              if (task.project != null) ...[
                _buildProjectSection(task),
                const SizedBox(height: AppSpacing.xl),
              ],

              _buildDeadlineSection(task, context),

              const SizedBox(height: AppSpacing.md),

              if (task.priority != null || task.difficulty != null) ...[
                const Divider(),

                const SizedBox(height: AppSpacing.md),
              ],

              if (task.priority != null) ...[
                _buildTaskPrioritySection(task, context),

                const SizedBox(height: AppSpacing.md),
              ],

              if (task.difficulty != null) ...[
                _buildTaskDifficultySection(task, context),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildDeadlineSection(Task task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: 'Deadline',
          icon: Icons.calendar_today_rounded,
          leadingAction: _buildSectionTextButton(
            label: 'Change deadline',
            onTap: () => _onChangeDeadlineTapped(context, task),
          ),
        ),

        const SizedBox(height: AppSpacing.sm),
        AppContainer(
          onTap: () {
            _onChangeDeadlineTapped(context, task);
          },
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
                  "${task.taskDeadline.daysUntil().abs()} day${[0, 1].contains(task.taskDeadline.daysUntil()) ? '' : 's'} ${task.taskDeadline.daysUntil() >= 0 ? 'left' : 'ago'}",
                  colorType: task.taskDeadline.daysUntil() >= 0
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

  Future<void> _onChangeDeadlineTapped(BuildContext context, Task task) async {
    final selectedDate = await DatePickerService.selectDate(
      context,
      helpText: 'Select new deadline',
      periodType: task.timePeriod.timePeriodType,
      initialDate: task.timePeriod.timeValue,
    );

    if (selectedDate == null || !context.mounted) return;

    if (selectedDate == task.timePeriod.timeValue) return;

    if (task.subTasks.isEmpty) {
      _dispatchDeadlineChange(context, task, selectedDate);
      return;
    }

    unawaited(
      ChangeDeadlineConfirmationModal.showConfirmationDialog(
        context,
        task,
        selectedDate,
        () => _dispatchDeadlineChange(context, task, selectedDate),
      ),
    );
  }

  void _dispatchDeadlineChange(
    BuildContext context,
    Task task,
    DateTime selectedDate,
  ) {
    context.read<TasksBloc>().add(
      TasksBlocEvent.changeTaskDeadline(
        ChangeTaskDeadlineDto(task: task, newTimePeriodValue: selectedDate),
      ),
    );
  }

  Widget _buildTaskDifficultySection(Task task, BuildContext context) {
    return Column(
      children: [
        const AppSectionHeader(
          title: 'Task Difficulty',
          icon: Icons.leaderboard_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        _BottomSheetEdgeToEdgeScroll(
          child: Row(
            children: [
              _buildTaskButton(
                isActive: task.difficulty == 1,
                label: 'Low',
                backgroundColor: AppColorType.primaryTransparent,
                textColor: AppColorType.primary,
                onTap: () => _setTaskDifficulty(context, 1, task),
              ),
              const SizedBox(width: AppSpacing.md),
              _buildTaskButton(
                isActive: task.difficulty == 2,
                label: 'Medium',
                backgroundColor: AppColorType.primaryTransparent,
                textColor: AppColorType.primary,
                onTap: () => _setTaskDifficulty(context, 2, task),
              ),
              const SizedBox(width: AppSpacing.md),
              _buildTaskButton(
                isActive: task.difficulty == 3,
                label: 'Hard',
                backgroundColor: AppColorType.ternaryTransparent,
                textColor: AppColorType.ternary,
                onTap: () => _setTaskDifficulty(context, 3, task),
              ),
              const SizedBox(width: AppSpacing.md),
              _buildTaskButton(
                isActive: task.difficulty == 4,
                label: 'Hardcore',
                backgroundColor: AppColorType.errorTransparent,
                textColor: AppColorType.errorLight,
                onTap: () => _setTaskDifficulty(context, 4, task),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTaskPrioritySection(Task task, BuildContext context) {
    return Column(
      children: [
        const AppSectionHeader(
          title: 'Task Priority',
          icon: Icons.flag_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        _BottomSheetEdgeToEdgeScroll(
          child: Row(
            children: [
              _buildTaskButton(
                isActive: task.priority == TaskPriorityType.low,
                label: 'Low',
                backgroundColor: AppColorType.primaryTransparent,
                textColor: AppColorType.primary,
                onTap: () =>
                    _setTaskPriority(context, TaskPriorityType.low, task),
              ),
              const SizedBox(width: AppSpacing.md),
              _buildTaskButton(
                isActive: task.priority == TaskPriorityType.normal,
                label: 'Normal',
                backgroundColor: AppColorType.primaryTransparent,
                textColor: AppColorType.primary,
                onTap: () =>
                    _setTaskPriority(context, TaskPriorityType.normal, task),
              ),
              const SizedBox(width: AppSpacing.md),
              _buildTaskButton(
                isActive: task.priority == TaskPriorityType.high,
                label: 'High',
                backgroundColor: AppColorType.ternaryTransparent,
                textColor: AppColorType.ternary,
                onTap: () =>
                    _setTaskPriority(context, TaskPriorityType.high, task),
              ),
              const SizedBox(width: AppSpacing.md),
              _buildTaskButton(
                isActive: task.priority == TaskPriorityType.critical,
                label: 'Critical',
                backgroundColor: AppColorType.errorTransparent,
                textColor: AppColorType.errorLight,
                onTap: () => _setTaskPriority(
                  context,
                  TaskPriorityType.critical,
                  task,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _setTaskPriority(
    BuildContext context,
    TaskPriorityType priority,
    Task task,
  ) {
    context.read<TasksBloc>().add(
      TasksBlocEvent.updateTask(
        TaskModificationDto(originalTask: task, priority: priority),
      ),
    );
  }

  void _setTaskDifficulty(BuildContext context, int difficulty, Task task) {
    context.read<TasksBloc>().add(
      TasksBlocEvent.updateTask(
        TaskModificationDto(originalTask: task, difficulty: difficulty),
      ),
    );
  }

  Widget _buildTaskButton({
    required bool isActive,
    required String label,
    required AppColorType backgroundColor,
    required AppColorType textColor,
    required VoidCallback? onTap,
  }) {
    return AppButton.largePrimary(
      overlayColor: AppColorType.transparent,
      backgroundColor: isActive ? backgroundColor : AppColorType.containerDark,
      textColor: isActive ? textColor : AppColorType.textLight,
      text: label,
      onPressed: () {
        if (onTap != null) {
          onTap();
        }
      },
    );
  }

  Widget _buildSectionTextButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          AppText.medium(
            label,
            colorType: AppColorType.textDark,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(width: AppSpacing.xs),
          const AppIcon(
            icon: Icons.chevron_right_rounded,
            color: AppColorType.primary,
            size: AppSpacing.md,
          ),
        ],
      ),
    );
  }

  Widget _buildParentTaskSection(Task task, BuildContext context) {
    final parentTask = task.parentTask;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: 'Parent task',
          icon: Icons.link_rounded,
          leadingAction: _buildSectionTextButton(
            label: parentTask == null ? 'Setup parent task' : 'Change parent',
            onTap: () => _onChangeParentTaskTapped(task, context),
          ),
        ),

        const SizedBox(height: AppSpacing.sm),

        if (parentTask != null) ...[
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
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: AppText.medium(
                    parentTask.name.removeNewLines(),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                const SizedBox(width: AppSpacing.sm),

                AppIconButton(
                  icon: Icons.close_rounded,
                  iconColor: AppColorType.secondaryDeep,
                  ignorePadding: true,
                  onPressed: () {
                    RemoveParentTaskModal.showRemoveParentConfirmationDialog(
                      context,
                      task,
                      () {
                        context.read<TasksBloc>().add(
                          TasksBlocEvent.changeParentTask(
                            ChangeParentTaskDto(
                              task: task,
                              newParentTask: null,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ] else ...[
          AppText.body(
            'This task has no parent task.',
            colorType: AppColorType.textLight,
          ),
        ],
      ],
    );
  }

  Future<void> _onChangeParentTaskTapped(
    Task currentTask,
    BuildContext context,
  ) async {
    final selectedTaskId = await BottomSheetService.showBottomSheet<String>(
      usePadding: false,
      sheetExtend: 0.9,
      child: TaskSearchPage(
        isSelectionMode: true,
        customFilter: (candidateTask) =>
            candidateTask.premadeTaskId == null &&
            candidateTask.project?.id == currentTask.project?.id &&
            currentTask.canHaveAsParent(candidateTask),
      ),
    );

    if (selectedTaskId == null || !context.mounted) {
      return;
    }

    final tasksState = context.read<TasksBloc>().state;
    final newParentTask = tasksState.allTasks
        .where((t) => t.id == selectedTaskId)
        .firstOrNull;

    if (newParentTask == null) {
      return;
    }

    context.read<TasksBloc>().add(
      TasksBlocEvent.changeParentTask(
        ChangeParentTaskDto(task: currentTask, newParentTask: newParentTask),
      ),
    );
  }

  Widget _buildLinkedGoalSection(Task task, BuildContext context) {
    return BlocBuilder<GoalBloc, GoalBlocState>(
      builder: (context, goalState) {
        Goal? linkedGoal;
        if (task.linkedGoal != null) {
          linkedGoal = goalState.allGoals
              .where((g) => g.id == task.linkedGoal!.id)
              .firstOrNull;
        }
        // walk past structural day containers to the week the user sees as the goal
        final navigationGoal = linkedGoal?.navigableGoal;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'Linked Goal',
              icon: Icons.flag_rounded,
            ),
            const SizedBox(height: AppSpacing.sm),
            if (navigationGoal != null) ...[
              AppContainer(
                onTap: () {
                  // close the sheet first, then push goal detail as a normal route
                  Navigator.of(context, rootNavigator: true).pop();
                  GoalDetailRoute(
                    goalId: navigationGoal.id,
                  ).push<void>(context);
                },
                width: double.infinity,
                backgroundColor: AppColorType.primaryTransparent,
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AppIcon(
                      icon: Icons.flag_rounded,
                      color: AppColorType.primary,
                      size: 16,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: AppText.medium(
                        navigationGoal.displayName.removeNewLines(),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    AppIconButton(
                      icon: Icons.close_rounded,
                      iconColor: AppColorType.primaryDeep,
                      ignorePadding: true,
                      onPressed: () => _onUnlinkGoalTapped(task, context),
                    ),
                  ],
                ),
              ),
            ] else ...[
              AppText.body(
                'This task is not linked to any goal.',
                colorType: AppColorType.textLight,
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildProjectSection(Task task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(
          title: 'Project',
          icon: Icons.folder_rounded,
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
                task.project!.name,
                colorType: AppColorType.textPrimary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _onUnlinkGoalTapped(Task task, BuildContext context) {
    if (task.linkedGoal == null) return;

    context.read<GoalBloc>().add(
      GoalBlocEvent.unlinkTaskFromGoal(
        LinkTaskToGoalDto(goalId: task.linkedGoal!.id, taskId: task.id),
      ),
    );
  }

  Widget _buildSubTasksSection(Task task, BuildContext context) {
    return AppDropdown(
      dropdownTitle: 'Sub-tasks',
      leftIcon: Icons.list_rounded,
      customLeading: task.subTasks.isNotEmpty
          ? AppText.medium(
              '${task.subTasks.numberOfCompletedTasks} / ${task.subTasks.length}',
              colorType: AppColorType.textLight,
            )
          : null,
      children: [
        AppContainer(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: TaskListWithCreator(
            timePeriodType: task.timePeriod.timePeriodType,
            date: task.timePeriod.timeValue,
            parentTask: task,
            // show every subtask here, ignore period grouping
            skipCrossTimePeriodSubtasks: false,
          ),
        ),
      ],
    );
  }

  Widget _buildTopMetaRow(Task task, BuildContext context) {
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

        const Spacer(),

        _buildContextMenuButton(task, context),
      ],
    );
  }

  Widget _buildContextMenuButton(Task task, BuildContext context) {
    return AppContextMenuButton(
      items: [
        AppContextMenuItem(
          value: 'copy',
          icon: Icons.copy_rounded,
          label: 'Copy task name',
          labelColor: AppColorType.textPrimary,
        ),
        AppContextMenuItem(
          value: 'delete',
          icon: Icons.delete_outline_rounded,
          label: 'Delete task',
          boldLabel: true,
          labelColor: AppColorType.errorLight,
        ),
      ],
      onItemSelected: (value) {
        switch (value) {
          case 'copy':
            _copyTaskName(task, context);
          case 'delete':
            _deleteTask(task, context);
        }
      },
    );
  }

  void _copyTaskName(Task task, BuildContext context) {
    Clipboard.setData(ClipboardData(text: task.name));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: AppText.body('Task name copied to clipboard'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _deleteTask(Task task, BuildContext context) async {
    unawaited(
      DeleteTaskModal.showDeleteTaskConfirmationDialog(context, task, ({
        required deleteSubtasks,
      }) {
        if (context.mounted) {
          context.read<TasksBloc>().add(
            TasksBlocEvent.deleteTask(
              DeleteTaskDto(task: task, deleteSubtasks: deleteSubtasks),
            ),
          );
        }
      }),
    );
  }
}

// focus guarded didUpdateWidget stops bloc rebuilds from resetting the cursor.
// dispatches every keystroke, the bloc debounces.
class _TaskHeaderEditor extends StatefulWidget {
  const _TaskHeaderEditor({required this.task});

  final Task task;

  @override
  State<_TaskHeaderEditor> createState() => _TaskHeaderEditorState();
}

class _TaskHeaderEditorState extends State<_TaskHeaderEditor> {
  static const String _nameControl = 'name';
  static const String _descriptionControl = 'description';

  late final FormGroup _form;
  late final FocusNode _nameFocusNode;
  late final FocusNode _descriptionFocusNode;

  @override
  void initState() {
    super.initState();
    _nameFocusNode = FocusNode();
    _descriptionFocusNode = FocusNode();
    _form = FormGroup({
      _nameControl: FormControl<String>(value: widget.task.name),
      _descriptionControl: FormControl<String>(
        value: widget.task.description,
      ),
    });
  }

  @override
  void didUpdateWidget(covariant _TaskHeaderEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_nameFocusNode.hasFocus && oldWidget.task.name != widget.task.name) {
      _form.control(_nameControl).value = widget.task.name;
    }
    if (!_descriptionFocusNode.hasFocus &&
        oldWidget.task.description != widget.task.description) {
      _form.control(_descriptionControl).value = widget.task.description;
    }
  }

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _form.dispose();
    super.dispose();
  }

  void _onNameChanged(String? value) {
    if (value == null) return;
    context.read<TasksBloc>().add(
      TasksBlocEvent.updateTask(
        TaskModificationDto(originalTask: widget.task, name: value),
      ),
    );
  }

  void _onDescriptionChanged(String? value) {
    if (value == null) return;
    context.read<TasksBloc>().add(
      TasksBlocEvent.updateTask(
        TaskModificationDto(originalTask: widget.task, description: value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 11),
                child: TaskCheckbox(task: widget.task, largeCheckbox: true),
              ),
              Expanded(
                child: ReactiveAppTextField(
                  formControlName: _nameControl,
                  labelText: 'Task name',
                  isTitle: true,
                  isTransparent: true,
                  showFocusBorder: false,
                  focusNode: _nameFocusNode,
                  onChange: _onNameChanged,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ReactiveAppTextField(
            formControlName: _descriptionControl,
            customFillColorType: AppColorType.containerDark,
            minLines: 2,
            showFocusBorder: false,
            unlimitedLines: true,
            labelText: 'Description',
            focusNode: _descriptionFocusNode,
            onChange: _onDescriptionChanged,
          ),
        ],
      ),
    );
  }
}

// cancels the sheet horizontal padding so the fade sits at the screen edges
class _BottomSheetEdgeToEdgeScroll extends StatelessWidget {
  const _BottomSheetEdgeToEdgeScroll({required this.child});

  final Widget child;

  static const double _bottomSheetHorizontalPadding = AppSpacing.md;
  // matches AppButton.largePrimary height used for the chips
  static const double _chipRowHeight = 48;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final extendedWidth =
            constraints.maxWidth + _bottomSheetHorizontalPadding * 2;
        return SizedBox(
          height: _chipRowHeight,
          child: OverflowBox(
            maxWidth: extendedWidth,
            minWidth: extendedWidth,
            maxHeight: _chipRowHeight,
            minHeight: _chipRowHeight,
            child: FadingEdge(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: _bottomSheetHorizontalPadding,
                ),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
