import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_settings_update_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_update_dto.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_reminder_constants.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/widgets/retrospection_reminders_section.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class CustomGoalSettingsPage extends StatefulWidget {
  const CustomGoalSettingsPage({required this.goalId, super.key});
  final String goalId;

  @override
  State<CustomGoalSettingsPage> createState() => _CustomGoalSettingsPageState();
}

class _CustomGoalSettingsPageState extends State<CustomGoalSettingsPage> {
  static const String _nameKey = 'name';
  static const String _descriptionKey = 'description';
  static const String _motivationKey = 'motivation';
  static const String _desiredOutcomeKey = 'desired_outcome';

  late final FormGroup _form;
  bool _formSeeded = false;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _nameKey: FormControl<String>(
        value: '',
        validators: [Validators.required, Validators.minLength(1)],
      ),
      _descriptionKey: FormControl<String>(value: ''),
      _motivationKey: FormControl<String>(value: ''),
      _desiredOutcomeKey: FormControl<String>(value: ''),
      RetrospectionRemindersSection.weeklyEnabledKey: FormControl<bool>(
        value: false,
      ),
      RetrospectionRemindersSection.monthlyEnabledKey: FormControl<bool>(
        value: false,
      ),
      RetrospectionRemindersSection.reminderMinuteOfDayKey: FormControl<int>(
        value: defaultRetrospectionReminderMinuteOfDay,
      ),
    });

    // seed synchronously since the global bloc usually has the goal already
    final goal = context.read<GoalBloc>().state.allGoals.findById(
      widget.goalId,
    );
    if (goal != null) _seedForm(goal);
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _seedForm(Goal goal) {
    if (_formSeeded) return;
    _formSeeded = true;
    _form.control(_nameKey).value = goal.name;
    _form.control(_descriptionKey).value = goal.description;
    _form.control(_motivationKey).value = goal.motivation ?? '';
    _form.control(_desiredOutcomeKey).value = goal.desiredOutcome ?? '';
    _form.control(RetrospectionRemindersSection.weeklyEnabledKey).value =
        goal.weeklyRetrospectionEnabled;
    _form.control(RetrospectionRemindersSection.monthlyEnabledKey).value =
        goal.monthlyRetrospectionEnabled;
    _form.control(RetrospectionRemindersSection.reminderMinuteOfDayKey).value =
        goal.reflectionReminderMinuteOfDay ??
        defaultRetrospectionReminderMinuteOfDay;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GoalBloc, GoalBlocState>(
      listenWhen: (prev, curr) =>
          curr.allGoals.findById(widget.goalId) != null && !_formSeeded,
      listener: (context, state) {
        final goal = state.allGoals.findById(widget.goalId);
        if (goal != null) _seedForm(goal);
      },
      builder: (context, state) {
        final goal = state.allGoals.findById(widget.goalId);

        if (goal == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted && context.canPop()) context.pop();
          });
          return PageRoot(
            title: 'Goal Settings',
            smallAppBar: true,
            body: Center(child: AppText.body('Goal not found')),
          );
        }

        final isRoot = goal.parentGoal == null;

        return PageRoot(
          title: 'Goal Settings',
          smallAppBar: true,
          smallAppBarSubTitle: goal.name.isEmpty ? null : goal.name,
          body: ReactiveForm(
            formGroup: _form,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: AppSpacing.xxl * 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGoalDetailsSection(isRoot: isRoot),
                  if (isRoot) ...[
                    const SizedBox(height: AppSpacing.xl),
                    RetrospectionRemindersSection(form: _form),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  AppButton.largePrimary(
                    text: 'Save',
                    fullWidth: true,
                    onPressed: () => _onSave(context, goal, isRoot: isRoot),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGoalDetailsSection({required bool isRoot}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldHeader('Name'),
        const SizedBox(height: AppSpacing.xs),
        ReactiveAppTextField(
          formControlName: _nameKey,
          labelText: 'Goal name',
          customFillColorType: AppColorType.containerDark,
          showFocusBorder: false,
          maxLines: 1,
          validationMessages: {
            ValidationMessage.required: (_) => 'Required',
            ValidationMessage.minLength: (_) => 'Required',
          },
        ),
        const SizedBox(height: AppSpacing.md),
        const _FieldHeader('Description'),
        const SizedBox(height: AppSpacing.xs),
        ReactiveAppTextField(
          formControlName: _descriptionKey,
          labelText: 'Goal description',
          customFillColorType: AppColorType.containerDark,
          showFocusBorder: false,
          minLines: 2,
          maxLines: 5,
        ),
        if (isRoot) ...[
          const SizedBox(height: AppSpacing.md),
          const _FieldHeader('Why this goal matters'),
          const SizedBox(height: AppSpacing.xs),
          ReactiveAppTextField(
            formControlName: _motivationKey,
            labelText: 'Motivation',
            customFillColorType: AppColorType.containerDark,
            showFocusBorder: false,
            minLines: 2,
            maxLines: 5,
          ),
          const SizedBox(height: AppSpacing.md),
          const _FieldHeader('Desired outcome'),
          const SizedBox(height: AppSpacing.xs),
          ReactiveAppTextField(
            formControlName: _desiredOutcomeKey,
            labelText: 'What does success look like',
            customFillColorType: AppColorType.containerDark,
            showFocusBorder: false,
            minLines: 2,
            maxLines: 5,
          ),
        ],
      ],
    );
  }

  void _onSave(BuildContext context, Goal goal, {required bool isRoot}) {
    if (_form.invalid) {
      _form.markAllAsTouched();
      return;
    }

    final name = (_form.control(_nameKey).value as String? ?? '').trim();
    final description = (_form.control(_descriptionKey).value as String? ?? '')
        .trim();
    final motivation = _form.control(_motivationKey).value as String? ?? '';
    final desiredOutcome =
        _form.control(_desiredOutcomeKey).value as String? ?? '';

    final nameChanged = name.isNotEmpty && name != goal.name;
    final descriptionChanged = description != goal.description;

    final bloc = context.read<GoalBloc>();

    if (nameChanged || descriptionChanged) {
      bloc.add(
        GoalBlocEvent.updateGoal(
          GoalUpdateDto(
            goal: goal,
            name: nameChanged ? name : null,
            description: descriptionChanged ? description : null,
          ),
        ),
      );
    }

    if (isRoot) {
      final weeklyEnabled =
          _form.control(RetrospectionRemindersSection.weeklyEnabledKey).value
              as bool? ??
          false;
      final monthlyEnabled =
          _form.control(RetrospectionRemindersSection.monthlyEnabledKey).value
              as bool? ??
          false;
      final hasAnyRetrospection = weeklyEnabled || monthlyEnabled;
      final reminderMinuteOfDay =
          _form
                  .control(RetrospectionRemindersSection.reminderMinuteOfDayKey)
                  .value
              as int? ??
          defaultRetrospectionReminderMinuteOfDay;

      bloc.add(
        GoalBlocEvent.updateGoalSettings(
          GoalSettingsUpdateDto(
            goal: goal,
            motivation: motivation,
            desiredOutcome: desiredOutcome,
            weeklyRetrospectionEnabled: weeklyEnabled,
            monthlyRetrospectionEnabled: monthlyEnabled,
            reflectionReminderMinuteOfDay: hasAnyRetrospection
                ? reminderMinuteOfDay
                : null,
          ),
        ),
      );
    }

    context.pop();
  }
}

class _FieldHeader extends StatelessWidget {
  const _FieldHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return AppText.medium(
      text,
      colorType: AppColorType.textLight,
      boldText: true,
    );
  }
}
