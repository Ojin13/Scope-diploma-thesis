import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class PremadeGoalSubGoalsPreview extends StatelessWidget {
  const PremadeGoalSubGoalsPreview({
    required this.subGoals,
    super.key,
  });

  final List<PremadeGoal> subGoals;

  @override
  Widget build(BuildContext context) {
    if (subGoals.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body('Sub-goals', boldText: true, bigBody: true),
        const SizedBox(height: AppSpacing.sm),
        ...subGoals.map(
          (subGoal) => _buildSubGoalItem(subGoal, depth: 0),
        ),
      ],
    );
  }

  Widget _buildSubGoalItem(PremadeGoal subGoal, {required int depth}) {
    return Padding(
      padding: EdgeInsets.only(
        left: depth * AppSpacing.md,
        bottom: AppSpacing.xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppContainer(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Row(
              children: [
                const AppIcon(
                  icon: Icons.subdirectory_arrow_right_rounded,
                  size: 18,
                  color: AppColorType.textLight,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.body(
                        subGoal.name,
                        boldText: true,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Row(
                        children: [
                          _buildChip(
                            'Difficulty: ${subGoal.difficulty}',
                            Icons.fitness_center_rounded,
                          ),
                          if (subGoal.connectedTasks.isNotEmpty) ...[
                            const SizedBox(width: AppSpacing.sm),
                            _buildChip(
                              '${subGoal.totalTaskCount} tasks',
                              Icons.task_alt_rounded,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ...subGoal.subGoals.map(
            (nested) => _buildSubGoalItem(nested, depth: depth + 1),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String text, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(icon: icon, size: 13, color: AppColorType.textLight),
        const SizedBox(width: AppSpacing.xxs),
        AppText.small(text, colorType: AppColorType.textLight),
      ],
    );
  }
}
