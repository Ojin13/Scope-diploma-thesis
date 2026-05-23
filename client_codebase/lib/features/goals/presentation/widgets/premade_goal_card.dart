import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/images/app_image.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class PremadeGoalCard extends StatelessWidget {
  const PremadeGoalCard({
    required this.premadeGoal,
    this.userOwnedGoalId,
    super.key,
  });

  final PremadeGoal premadeGoal;
  final String? userOwnedGoalId;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: EdgeInsets.zero,
      onTap: () => _navigateToDetail(context),
      backgroundColor: AppColorType.containerDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (premadeGoal.imagePath != null)
            AppImage.asset(
              assetPath: premadeGoal.imagePath!,
              width: double.infinity,
              height: 100,
              fit: BoxFit.cover,
              roundTL: true,
              roundTR: true,
            ),

          const SizedBox(height: AppSpacing.sm),

          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.sm,
              right: AppSpacing.sm,
              bottom: AppSpacing.sm,
            ),
            child: _buildBody(context),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final description = premadeGoal.description.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AppText.small(
          'Premade Journey',
          colorType: AppColorType.textLight,
        ),

        AppText.body(
          premadeGoal.name,
          maxLines: 2,
          bigBody: true,
          boldText: true,
          overflow: TextOverflow.ellipsis,
        ),

        const SizedBox(height: AppSpacing.xxs),

        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.xs,
          ),
          child: _buildMetadataRow(),
        ),

        if (description.isNotEmpty) ...[
          const Divider(
            thickness: 0,
            height: AppSpacing.sm,
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            colorType: AppColorType.textLight,
          ),
        ],
        const SizedBox(height: AppSpacing.mdx),
        AppButton.smallPrimary(
          text: userOwnedGoalId != null ? 'Open Detail' : 'View Goal',
          icon: Icons.chevron_right_rounded,
          fullWidth: true,
          smallText: true,
          iconOnRight: true,
          onPressed: () => _navigateToDetail(context),
        ),
      ],
    );
  }

  Widget _buildMetadataRow() {
    final durationText = _formatDuration();
    final subGoalCount = premadeGoal.totalSubGoalCount;
    final difficultyText = switch (premadeGoal.difficulty) {
      1 => 'Easy',
      2 => 'Medium',
      3 => 'Hard',
      _ => 'Very Hard',
    };

    return Row(
      children: [
        _IconLabel(
          icon: Icons.calendar_month,
          label: durationText,
        ),

        const SizedBox(width: AppSpacing.md),

        _IconLabel(
          icon: Icons.signal_cellular_alt_rounded,
          label: difficultyText,
        ),
        if (subGoalCount > 0) ...[
          const SizedBox(width: AppSpacing.md),
          _IconLabel(
            icon: Icons.flag_rounded,
            label: '$subGoalCount Milestone${subGoalCount != 1 ? 's' : ''}',
          ),
        ],
      ],
    );
  }

  String _formatDuration() {
    final int count;
    final TimePeriodType periodType;

    if (premadeGoal.isContainer && premadeGoal.subGoals.isNotEmpty) {
      count = premadeGoal.subGoals.length;
      periodType = premadeGoal.subGoals.first.timePeriodType;
    } else {
      count = 1;
      periodType = premadeGoal.timePeriodType;
    }

    return switch (periodType) {
      TimePeriodType.day => '$count day${count != 1 ? 's' : ''}',
      TimePeriodType.week => '$count week${count != 1 ? 's' : ''}',
      TimePeriodType.month =>
        count >= 12
            ? '${count ~/ 12} year${(count ~/ 12) != 1 ? 's' : ''}'
            : '$count month${count != 1 ? 's' : ''}',
      TimePeriodType.year => '$count year${count != 1 ? 's' : ''}',
    };
  }

  void _navigateToDetail(BuildContext context) {
    if (userOwnedGoalId != null) {
      GoalDetailRoute(goalId: userOwnedGoalId!).push<void>(context);
    } else {
      PremadeGoalDetailRoute(premadeGoalId: premadeGoal.id).push<void>(context);
    }
  }
}

class _IconLabel extends StatelessWidget {
  const _IconLabel({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(
          icon: icon,
          size: AppSpacing.md,
          color: AppColorType.secondary,
        ),
        const SizedBox(width: AppSpacing.xs),
        AppText.small(
          label,
          boldText: true,
          colorType: AppColorType.textLight,
        ),
      ],
    );
  }
}
