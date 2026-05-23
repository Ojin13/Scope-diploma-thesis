import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class PremadeGoalGuidedJournalPreview extends StatelessWidget {
  const PremadeGoalGuidedJournalPreview({
    required this.guidedJournals,
    super.key,
  });

  final List<PremadeGoalGuidedJournal> guidedJournals;

  @override
  Widget build(BuildContext context) {
    if (guidedJournals.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body('Journal prompts', boldText: true, bigBody: true),
        const SizedBox(height: AppSpacing.sm),
        ...guidedJournals.map(
          (prompt) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: _buildPromptItem(prompt),
          ),
        ),
      ],
    );
  }

  Widget _buildPromptItem(PremadeGoalGuidedJournal prompt) {
    final name = prompt.questionSet?.name ?? 'Journal Prompt';

    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          const AppIcon(
            icon: Icons.edit_note_rounded,
            size: 18,
            color: AppColorType.secondary,
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  name,
                  boldText: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Row(
                  children: [
                    if (prompt.isRequired)
                      _buildChip(
                        'Required',
                        Icons.lock_rounded,
                        AppColorType.progressOrange,
                      )
                    else
                      _buildChip(
                        'Optional',
                        Icons.lock_open_rounded,
                        AppColorType.textLight,
                      ),
                    if (prompt.questionSet != null) ...[
                      const SizedBox(width: AppSpacing.sm),
                      _buildChip(
                        '${prompt.questionSet!.questionCount} questions',
                        Icons.quiz_rounded,
                        AppColorType.textLight,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String text, IconData icon, AppColorType color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(icon: icon, size: 13, color: color),
        const SizedBox(width: AppSpacing.xxs),
        AppText.small(text, colorType: color),
      ],
    );
  }
}
