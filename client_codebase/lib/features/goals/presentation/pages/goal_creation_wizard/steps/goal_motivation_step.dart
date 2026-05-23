import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/bloc/goal_creation_wizard_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class GoalMotivationStep extends StatefulWidget {
  const GoalMotivationStep({super.key});

  @override
  State<GoalMotivationStep> createState() => _GoalMotivationStepState();
}

class _GoalMotivationStepState extends State<GoalMotivationStep>
    with AutomaticKeepAliveClientMixin {
  static const _motivationKey = 'motivation';

  late final FormGroup _form;
  bool _formSeeded = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _motivationKey: FormControl<String>(value: ''),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _syncToBloc() {
    final motivation = _form.control(_motivationKey).value as String? ?? '';
    context.read<GoalCreationWizardBloc>().add(
      GoalCreationWizardEvent.updateMotivation(motivation),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocListener<GoalCreationWizardBloc, GoalCreationWizardState>(
      listenWhen: (prev, curr) => !_formSeeded,
      listener: (context, state) {
        if (state.motivation.isNotEmpty) {
          _form.control(_motivationKey).value = state.motivation;
          _formSeeded = true;
        }
      },
      child: ReactiveForm(
        formGroup: _form,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.heading('Why this goal matters')
                  .animate()
                  .fade(duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
              const SizedBox(height: AppSpacing.xs),
              AppText.body(
                'Goals with personal meaning are far more likely to succeed. What is your core motivation for this journey?',
                colorType: AppColorType.textLight,
              ).animate().fade(delay: 100.ms, duration: 300.ms),
              const SizedBox(height: AppSpacing.lg),
              AppContainer(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: ReactiveAppTextField(
                      formControlName: _motivationKey,
                      labelText:
                          'E.g. I want to get in shape to have more energy and confidence in my daily life.',
                      maxLines: 10,
                      minLines: 3,
                      onChange: (_) => _syncToBloc(),
                    ),
                  )
                  .animate()
                  .fade(delay: 300.ms, duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}
