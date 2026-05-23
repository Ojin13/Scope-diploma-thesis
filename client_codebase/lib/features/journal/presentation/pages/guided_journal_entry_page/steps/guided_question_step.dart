import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/journal/presentation/pages/guided_journal_entry_page/bloc/guided_journal_entry_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class GuidedQuestionStep extends StatefulWidget {
  const GuidedQuestionStep({required this.questionIndex, super.key});

  final int questionIndex;

  @override
  State<GuidedQuestionStep> createState() => _GuidedQuestionStepState();
}

class _GuidedQuestionStepState extends State<GuidedQuestionStep>
    with AutomaticKeepAliveClientMixin {
  late final FormGroup _form;
  bool _formSeeded = false;
  bool _showTextField = false;

  static const String _answerFieldKey = 'answer_field';

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({_answerFieldKey: FormControl<String>(value: '')});
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _syncToBloc(BuildContext context, String value) {
    context.read<GuidedJournalEntryBloc>().add(
      GuidedJournalEntryBlocEvent.updateAnswer(value, widget.questionIndex),
    );
  }

  void _seedFormIfNeeded(GuidedJournalEntryBlocState state) {
    if (_formSeeded) return;
    if (state.answers.length <= widget.questionIndex) return;

    final answer = state.answers[widget.questionIndex];
    if (answer.isEmpty) return;

    _form.control(_answerFieldKey).value = answer;
    _formSeeded = true;
  }

  void _onTypewriterComplete() {
    Future<void>.delayed(const Duration(milliseconds: 150), () {
      if (mounted) {
        setState(() => _showTextField = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocConsumer<GuidedJournalEntryBloc, GuidedJournalEntryBlocState>(
      listenWhen: (prev, curr) =>
          !_formSeeded && curr.answers.length > widget.questionIndex,
      listener: (context, state) {
        _seedFormIfNeeded(state);
      },
      buildWhen: (prev, curr) {
        final prevAnswer = prev.answers.length > widget.questionIndex
            ? prev.answers[widget.questionIndex]
            : '';
        final currAnswer = curr.answers.length > widget.questionIndex
            ? curr.answers[widget.questionIndex]
            : '';
        return prevAnswer != currAnswer;
      },
      builder: (context, state) {
        // edit mode lands here with answers already populated
        _seedFormIfNeeded(state);
        final question = state.questionSet.questions[widget.questionIndex];

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TypewriterText(
                text: question,
                delay: const Duration(milliseconds: 300),
                onComplete: _onTypewriterComplete,
              ),
              const SizedBox(height: AppSpacing.sm),

              AnimatedOpacity(
                opacity: _showTextField ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeIn,
                child: AnimatedSlide(
                  offset: _showTextField ? Offset.zero : const Offset(0, 0.05),
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.medium(
                            'There is no right or wrong answer. Write whatever comes to mind. All your answers are securely encrypted so only you can read it.',
                            colorType: AppColorType.textLight,
                          )
                          .animate()
                          .fade(duration: const Duration(milliseconds: 300))
                          .slideY(
                            begin: 0.1,
                            duration: const Duration(milliseconds: 300),
                          ),

                      const SizedBox(height: AppSpacing.sm),

                      AppContainer(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        child: ReactiveForm(
                          formGroup: _form,
                          child: ReactiveAppTextField(
                            formControlName: _answerFieldKey,
                            maxLines: 9999,
                            minLines: 5,
                            labelText: 'Write your thoughts...',
                            onChange: (value) =>
                                _syncToBloc(context, value ?? ''),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        );
      },
    );
  }
}
