import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/presentation/extensions/difficulty_display_extensions.dart';
import 'package:scope/features/tasks/presentation/pages/task_detail/task_detail.dart';
import 'package:scope/features/tasks/presentation/widgets/task_checkbox.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/scroll/fading_edge.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    required this.task,
    super.key,
    this.customBackgroundColor,
    this.showArrow = true,
    this.showPriorityIndicator,
    this.showDifficultyIndicator,
    this.showDeadlineIndicator,
    this.showTimePeriodIndicator,
    this.selectionMode = false,
    this.isSelected = false,
    this.onTap,
  });

  final Task task;
  final AppColorType? customBackgroundColor;
  final bool showArrow;
  final bool? showPriorityIndicator;
  final bool? showDifficultyIndicator;
  final bool? showDeadlineIndicator;
  final bool? showTimePeriodIndicator;

  final bool selectionMode;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsBloc>().state.settings;
    final effectivePriority =
        showPriorityIndicator ?? settings.showPriorityIndicator ?? false;
    final effectiveDifficulty =
        showDifficultyIndicator ?? settings.showDifficultyIndicator ?? false;
    final effectiveDeadline =
        showDeadlineIndicator ?? settings.showDeadlineIndicator ?? false;
    final effectiveTimePeriod =
        showTimePeriodIndicator ?? settings.showTimePeriodIndicator ?? false;

    return AppContainer(
      onTap: () {
        if (selectionMode) {
          onTap?.call();
          return;
        }

        BottomSheetService.showBottomSheet<void>(
          scrollableContent: true,
          sheetExtend: 0.85,
          child: TaskDetail(taskId: task.id),
        );
      },
      backgroundColor: customBackgroundColor ?? AppColorType.inputColor,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _showMetaRow(
                  showPriority: effectivePriority,
                  showDifficulty: effectiveDifficulty,
                  showDeadline: effectiveDeadline,
                  showTimePeriod: effectiveTimePeriod,
                ),
                Row(
                  children: [
                    if (selectionMode) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm + AppSpacing.xxs,
                          vertical: AppSpacing.sm,
                        ),
                        child: AppIcon(
                          icon: isSelected
                              ? Icons.radio_button_checked_rounded
                              : Icons.radio_button_off_rounded,
                          color: isSelected
                              ? AppColorType.primary
                              : AppColorType.textLight,
                          size: 20,
                        ),
                      ),
                    ] else ...[
                      TaskCheckbox(task: task),
                    ],

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          right: AppSpacing.xs,
                          top: AppSpacing.sm,
                          bottom: AppSpacing.sm,
                        ),
                        child: AppText.medium(
                          task.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (showArrow) ...[
            const Padding(
              padding: EdgeInsets.only(right: AppSpacing.xs),
              child: AppIcon(
                icon: Icons.chevron_right_rounded,
                size: 20,
                color: AppColorType.textDark,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _showMetaRow({
    required bool showPriority,
    required bool showDifficulty,
    required bool showDeadline,
    required bool showTimePeriod,
  }) {
    final hasGoal = task.linkedGoal != null;
    final hasProject = task.project != null;
    final hasPriority = showPriority && task.priority != null;
    final hasDifficulty = showDifficulty && task.difficulty != null;
    if (!hasGoal &&
        !hasProject &&
        !hasPriority &&
        !showDeadline &&
        !hasDifficulty &&
        !showTimePeriod) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.smx,
        right: AppSpacing.smx,
        top: AppSpacing.sm,
      ),
      child: FadingEdge(
        fadeStart: false,
        child: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                if (hasGoal) ...[
                  Builder(
                    builder: (context) {
                      final goalName = _resolveGoalName(context);
                      if (goalName.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return _buildMetaIndicator(
                        icon: Icons.filter_center_focus,
                        label: goalName,
                        colorType: AppColorType.primary,
                      );
                    },
                  ),
                  if (task.linkedGoal != null)
                    const SizedBox(width: AppSpacing.smx),
                ],

                if (hasProject) ...[
                  _buildMetaIndicator(
                    icon: Icons.folder_rounded,
                    label: task.project!.name,
                    colorType: AppColorType.primary,
                  ),
                  const SizedBox(width: AppSpacing.smx),
                ],

                if (showPriority && task.priority != null) ...[
                  _buildMetaIndicator(
                    icon: Icons.flag_rounded,
                    label: task.priority!.displayName,
                    colorType: task.priority!.priorityColor,
                  ),
                  const SizedBox(width: AppSpacing.smx),
                ],

                if (showDifficulty && task.difficulty != null) ...[
                  _buildMetaIndicator(
                    icon: Icons.leaderboard_rounded,
                    label: task.difficulty!.difficultyLabel,
                    colorType: task.difficulty!.difficultyColor,
                  ),
                  const SizedBox(width: AppSpacing.smx),
                ],

                if (showDeadline) ...[
                  _buildMetaIndicator(
                    icon: Icons.calendar_today_rounded,
                    label: task.taskDeadline.toShortReadableDate(),
                    colorType: AppColorType.primary,
                  ),
                  const SizedBox(width: AppSpacing.smx),
                ],

                if (showTimePeriod) ...[
                  _buildMetaIndicator(
                    icon: Icons.access_time_rounded,
                    label:
                        '${task.timePeriod.timePeriodType.name.capitalize()} task',
                    colorType: AppColorType.primary,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetaIndicator({
    required IconData icon,
    required String label,
    required AppColorType colorType,
  }) {
    return Row(
      children: [
        AppIcon(icon: icon, size: 14, color: colorType),
        const SizedBox(width: AppSpacing.xs),
        AppText.small(label, colorType: AppColorType.textLight),
      ],
    );
  }

  String _resolveGoalName(BuildContext context) {
    if (task.linkedGoal == null) return '';

    final goal = context
        .read<GoalBloc>()
        .state
        .allGoals
        .where((g) => g.id == task.linkedGoal!.id)
        .firstOrNull;

    return goal?.displayName ?? '';
  }
}
