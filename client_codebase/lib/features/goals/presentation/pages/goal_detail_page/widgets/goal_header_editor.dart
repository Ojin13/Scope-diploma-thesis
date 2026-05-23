import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_update_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class GoalHeaderEditor extends StatefulWidget {
  const GoalHeaderEditor({required this.goal, super.key});

  final Goal goal;

  @override
  State<GoalHeaderEditor> createState() => _GoalHeaderEditorState();
}

class _GoalHeaderEditorState extends State<GoalHeaderEditor> {
  static const String _nameControl = 'name';
  static const String _descriptionControl = 'description';

  bool _isEditing = false;
  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _nameControl: FormControl<String>(
        value: widget.goal.name,
        validators: [Validators.required, Validators.minLength(1)],
      ),
      _descriptionControl: FormControl<String>(
        value: widget.goal.description,
      ),
    });
  }

  @override
  void didUpdateWidget(covariant GoalHeaderEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isEditing) return;
    if (oldWidget.goal.name != widget.goal.name) {
      _form.control(_nameControl).value = widget.goal.name;
    }
    if (oldWidget.goal.description != widget.goal.description) {
      _form.control(_descriptionControl).value = widget.goal.description;
    }
  }

  void _startEditing() {
    _form.control(_nameControl).value = widget.goal.name;
    _form.control(_descriptionControl).value = widget.goal.description;
    setState(() => _isEditing = true);
  }

  void _cancel() {
    _form.control(_nameControl).value = widget.goal.name;
    _form.control(_descriptionControl).value = widget.goal.description;
    setState(() => _isEditing = false);
  }

  void _save() {
    if (_form.invalid) {
      _form.markAllAsTouched();
      return;
    }

    final newName = (_form.control(_nameControl).value as String).trim();
    final newDescription =
        (_form.control(_descriptionControl).value as String? ?? '').trim();

    final nameChanged = newName != widget.goal.name && newName.isNotEmpty;
    final descriptionChanged = newDescription != widget.goal.description;

    if (nameChanged || descriptionChanged) {
      context.read<GoalBloc>().add(
        GoalBlocEvent.updateGoal(
          GoalUpdateDto(
            goal: widget.goal,
            name: nameChanged ? newName : null,
            description: descriptionChanged ? newDescription : null,
          ),
        ),
      );
    }

    setState(() => _isEditing = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isEditing) {
      return _buildEditMode();
    }
    return _buildViewMode();
  }

  Widget _buildViewMode() {
    final goal = widget.goal;
    final isCustomGoal = goal.premadeGoalId == null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: AppText.title(
                goal.name.isEmpty ? 'Unnamed Goal' : goal.name,
              ),
            ),
            if (isCustomGoal) ...[
              const SizedBox(width: AppSpacing.xs),
              AppIconButton(
                icon: Icons.edit_rounded,
                iconColor: AppColorType.textLight,
                size: AppSpacing.md,
                onPressed: _startEditing,
              ),
            ],
          ],
        ),
        if (goal.description.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            goal.description,
            colorType: AppColorType.textLight,
          ),
        ] else if (isCustomGoal) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            'No description',
            colorType: AppColorType.textLight,
          ),
        ],
      ],
    );
  }

  Widget _buildEditMode() {
    return ReactiveForm(
      formGroup: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ReactiveAppTextField(
            formControlName: _nameControl,
            labelText: 'Goal name',
            isTitle: true,
            isTransparent: true,
            showErrorText: false,
            maxLines: 1,
            validationMessages: {
              ValidationMessage.required: (_) => 'Required',
              ValidationMessage.minLength: (_) => 'Required',
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          ReactiveAppTextField(
            formControlName: _descriptionControl,
            labelText: 'Goal description',
            customFillColorType: AppColorType.containerDark,
            minLines: 2,
            showFocusBorder: false,
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppIconButton(
                icon: Icons.close_rounded,
                iconColor: AppColorType.textLight,
                onPressed: _cancel,
              ),
              AppIconButton(
                icon: Icons.check_rounded,
                iconColor: AppColorType.primary,
                onPressed: _save,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
