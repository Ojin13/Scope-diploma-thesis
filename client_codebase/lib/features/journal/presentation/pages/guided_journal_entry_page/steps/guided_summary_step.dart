import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/journal/presentation/pages/guided_journal_entry_page/bloc/guided_journal_entry_bloc.dart';
import 'package:scope_design/scope_design.dart';

class GuidedSummaryStep extends StatelessWidget {
  const GuidedSummaryStep({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GuidedJournalEntryBloc, GuidedJournalEntryBlocState>(
      builder: (context, state) {
        final questions = state.questionSet.questions;
        final answers = state.answers;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.heading('Review your answers')
                  .animate()
                  .fade(duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
              const SizedBox(height: AppSpacing.xs),
              AppText.body(
                'Review your journal before saving.',
                colorType: AppColorType.textLight,
              ).animate().fade(delay: 100.ms, duration: 300.ms),
              const SizedBox(height: AppSpacing.lg),
              for (var i = 0; i < questions.length; i++)
                _SummarySection(
                      label: questions[i],
                      value: i < answers.length ? answers[i] : '',
                    )
                    .animate()
                    .fade(
                      delay: Duration(milliseconds: 200 + i * 80),
                      duration: 300.ms,
                    )
                    .slideY(begin: 0.1, duration: 300.ms),
            ],
          ),
        );
      },
    );
  }
}

class _SummarySection extends StatelessWidget {
  const _SummarySection({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.small(
            label,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.xxs),
          AppText.body(value),
        ],
      ),
    );
  }
}
