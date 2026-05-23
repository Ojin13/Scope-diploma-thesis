import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/bloc/goal_creation_wizard_bloc.dart';
import 'package:scope/features/goals/presentation/widgets/goal_idea_examples_marquee.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class GoalIdeaStep extends StatefulWidget {
  const GoalIdeaStep({super.key});

  @override
  State<GoalIdeaStep> createState() => _GoalIdeaStepState();
}

class _GoalIdeaStepState extends State<GoalIdeaStep>
    with AutomaticKeepAliveClientMixin {
  static const _nameKey = 'name';
  static const _descriptionKey = 'description';

  late final FormGroup _form;
  bool _formSeeded = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _nameKey: FormControl<String>(
        value: '',
        validators: [Validators.required],
      ),
      _descriptionKey: FormControl<String>(value: ''),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _syncToBloc() {
    final name = _form.control(_nameKey).value as String? ?? '';
    final description = _form.control(_descriptionKey).value as String? ?? '';
    context.read<GoalCreationWizardBloc>().add(
      GoalCreationWizardEvent.updateGoalIdea(
        name: name,
        description: description,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocListener<GoalCreationWizardBloc, GoalCreationWizardState>(
      listenWhen: (prev, curr) => !_formSeeded,
      listener: (context, state) {
        if (state.goalName.isNotEmpty || state.goalDescription.isNotEmpty) {
          _form.control(_nameKey).value = state.goalName;
          _form.control(_descriptionKey).value = state.goalDescription;
          _formSeeded = true;
        }
      },
      child: ReactiveForm(
        formGroup: _form,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.heading('Your Goal Idea')
                  .animate()
                  .fade(duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
              const SizedBox(height: AppSpacing.xs),
              AppText.body(
                'What do you want to achieve? This can be something personal, '
                "professional or creative. Don't worry about the details yet.",
                colorType: AppColorType.textLight,
              ).animate().fade(delay: 100.ms, duration: 300.ms),
              const SizedBox(height: AppSpacing.lg),
              AppContainer(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Column(
                      children: [
                        ReactiveAppTextField(
                              formControlName: _nameKey,
                              labelText: 'Goal name',
                              maxLines: 1,
                              onChange: (_) => _syncToBloc(),
                              validationMessages: {
                                ValidationMessage.required: (_) =>
                                    'Please enter a goal name',
                              },
                            )
                            .animate()
                            .fade(delay: 200.ms, duration: 300.ms)
                            .slideY(begin: 0.1, duration: 300.ms),
                        const SizedBox(height: AppSpacing.smx),
                        ReactiveAppTextField(
                              formControlName: _descriptionKey,
                              labelText: 'Short description (optional)',
                              minLines: 2,
                              maxLines: 10,
                              onChange: (_) => _syncToBloc(),
                            )
                            .animate()
                            .fade(delay: 300.ms, duration: 300.ms)
                            .slideY(begin: 0.1, duration: 300.ms),
                      ],
                    ),
                  )
                  .animate()
                  .fade(delay: 200.ms, duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
              const SizedBox(height: AppSpacing.lg),
              const GoalIdeaExamplesMarquee(),
            ],
          ),
        ),
      ),
    );
  }
}
