import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/bloc/goal_creation_wizard_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class GoalOutcomeStep extends StatefulWidget {
  const GoalOutcomeStep({super.key});

  @override
  State<GoalOutcomeStep> createState() => _GoalOutcomeStepState();
}

class _GoalOutcomeStepState extends State<GoalOutcomeStep>
    with AutomaticKeepAliveClientMixin {
  static const _outcomeKey = 'desiredOutcome';

  late final FormGroup _form;
  bool _formSeeded = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _outcomeKey: FormControl<String>(value: ''),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _syncToBloc() {
    final outcome = _form.control(_outcomeKey).value as String? ?? '';
    context.read<GoalCreationWizardBloc>().add(
      GoalCreationWizardEvent.updateDesiredOutcome(outcome),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocListener<GoalCreationWizardBloc, GoalCreationWizardState>(
      listenWhen: (prev, curr) => !_formSeeded,
      listener: (context, state) {
        if (state.desiredOutcome.isNotEmpty) {
          _form.control(_outcomeKey).value = state.desiredOutcome;
          _formSeeded = true;
        }
      },
      child: ReactiveForm(
        formGroup: _form,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.heading('Define the desired outcome')
                  .animate()
                  .fade(duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
              const SizedBox(height: AppSpacing.xs),
              AppText.body(
                'What does success look like? Goals with clear measurable outcomes are more up to 3x more likely to be achieved.',
                colorType: AppColorType.textLight,
              ).animate().fade(delay: 100.ms, duration: 300.ms),
              const SizedBox(height: AppSpacing.sm),
              const Wrap(
                spacing: AppSpacing.sm,
                children: [
                  _ExampleChip(label: 'Run 5km without stopping'),
                  _ExampleChip(label: 'Read 6 books in a year'),
                  _ExampleChip(label: 'Save €5,000'),
                  _ExampleChip(
                    label: 'Being able to do 10 push-ups',
                  ),
                ],
              ).animate().fade(delay: 200.ms, duration: 300.ms),
              const SizedBox(height: AppSpacing.md),
              AppContainer(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: ReactiveAppTextField(
                      formControlName: _outcomeKey,
                      labelText: 'What does success look like?',
                      minLines: 2,
                      maxLines: 10,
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

class _ExampleChip extends StatelessWidget {
  const _ExampleChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final chipColor = Theme.of(
      context,
    ).extension<AppColors>()!.getColor(AppColorType.containerDark);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Chip(
        label: AppText.small(label, colorType: AppColorType.textLight),
        backgroundColor: chipColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.baseRadius),
        ),
        side: BorderSide.none,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      ),
    );
  }
}
