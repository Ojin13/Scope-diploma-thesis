import 'package:flutter/material.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class PremadeGoalTasksPreview extends StatelessWidget {
  const PremadeGoalTasksPreview({
    required this.tasks,
    super.key,
  });

  final List<PremadeTask> tasks;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body('Connected tasks', boldText: true, bigBody: true),
        const SizedBox(height: AppSpacing.sm),
        ...tasks.map((task) => _buildTaskItem(task, depth: 0)),
      ],
    );
  }

  Widget _buildTaskItem(PremadeTask task, {required int depth}) {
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
                AppIcon(
                  icon: depth > 0
                      ? Icons.subdirectory_arrow_right_rounded
                      : Icons.task_alt_rounded,
                  size: 18,
                  color: AppColorType.textLight,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.body(
                        task.name,
                        boldText: true,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (task.description.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xxs),
                        AppText.small(
                          task.description,
                          colorType: AppColorType.textLight,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xxs),
                      if (task.subTasks.isNotEmpty) ...[
                        Row(
                          children: [
                            _buildChip(
                              '${task.subTasks.length} sub-tasks',
                              Icons.account_tree_rounded,
                              AppColorType.textLight,
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          ...task.subTasks.map(
            (subTask) => _buildTaskItem(subTask, depth: depth + 1),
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
