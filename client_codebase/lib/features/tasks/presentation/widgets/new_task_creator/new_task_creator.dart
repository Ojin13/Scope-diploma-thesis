import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/projects/domain/models/project_selection.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_creation_dto.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_icon_button.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class NewTaskCreator extends StatefulWidget {
  const NewTaskCreator({
    required this.timePeriodType,
    required this.date,
    required this.onCancel,
    required this.onSubmit,
    super.key,
    this.parentTask,
    this.goalId,
  });
  final TimePeriodType timePeriodType;
  final DateTime date;
  final VoidCallback onCancel;
  final VoidCallback onSubmit;
  final Task? parentTask;
  final String? goalId;

  @override
  State<NewTaskCreator> createState() => _NewTaskCreatorState();
}

class _NewTaskCreatorState extends State<NewTaskCreator> {
  static const String _nameFieldKey = 'name';

  final FormGroup _form = FormGroup({
    _nameFieldKey: FormControl<String>(validators: [Validators.required]),
  });
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _form.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submitTask() {
    _form.markAllAsTouched();

    if (!_form.valid) return;

    final taskName = (_form.control(_nameFieldKey).value as String).trim();

    final projectSelection = context.read<ProjectBloc>().state.selection;
    // All, Personal, and Goal selections all create under Personal
    final projectId = switch (projectSelection) {
      AllProjects() => null,
      PersonalProject() => null,
      CustomProject(:final project) => project.id,
      GoalSelection() => null,
    };

    // auto link to the selected goal if caller did not specify one
    final goalId =
        widget.goalId ??
        switch (projectSelection) {
          GoalSelection(:final goal) => goal.id,
          _ => null,
        };

    context.read<TasksBloc>().add(
      TasksBlocEvent.createTask(
        TaskCreationDto(
          name: taskName,
          description: '',
          difficulty: 1,
          priority: TaskPriorityType.normal,
          timePeriodType: widget.timePeriodType,
          timePeriodValue: widget.date,
          parentTask: widget.parentTask,
          goalId: goalId,
          projectId: projectId,
        ),
      ),
    );
    widget.onSubmit();
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.sm,
          right: AppSpacing.sm,
        ),
        child: AppContainer(
          backgroundColor: AppColorType.inputColor,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Row(
            children: [
              AppIconButton(
                ignorePadding: true,
                icon: Icons.close_rounded,
                iconColor: AppColorType.textDark,
                onPressed: widget.onCancel,
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: ReactiveAppTextField(
                  maxLines: 1,
                  showErrorText: false,
                  formControlName: _nameFieldKey,
                  showFocusBorder: false,
                  focusNode: _focusNode,
                  onSubmit: _submitTask,
                  validationMessages: {
                    ValidationMessage.required: (_) =>
                        'Task name cannot be empty',
                  },
                  labelText: 'New task name',
                ),
              ),
              const SizedBox(width: AppSpacing.xs),

              AppIconButton(
                icon: Icons.check_rounded,
                iconColor: AppColorType.primary,
                onPressed: _submitTask,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
