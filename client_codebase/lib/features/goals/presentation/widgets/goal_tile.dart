import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/images/app_image.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/progress/app_progress_bar.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class GoalTile extends StatelessWidget {
  const GoalTile({
    required this.goal,
    super.key,
  });

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: EdgeInsets.zero,
      onTap: () {
        GoalDetailRoute(goalId: goal.id).push<void>(context);
      },
      backgroundColor: AppColorType.container,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (goal.imagePath != null)
            AppImage.asset(
              assetPath: goal.imagePath!,
              width: double.infinity,
              height: 100,
              fit: BoxFit.cover,
              roundTL: true,
              roundTR: true,
            ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (goal.premadeGoalId == null) _buildIconSection(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: _buildBody(context),
                  ),
                ),
                if (goal.deadline != null && goal.premadeGoalId == null)
                  _DaysRemainingSection(daysLeft: goal.daysUntilDeadline),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconSection() {
    const double sectionWidth = 50;

    return const AppContainer(
      minWidth: sectionWidth,
      height: double.infinity,
      padding: EdgeInsets.all(AppSpacing.sm),
      backgroundColor: AppColorType.black,
      roundBR: false,
      roundTR: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
        child: AppIcon(
          icon: Icons.flag_outlined,
          size: sectionWidth - AppSpacing.sm,
          color: AppColorType.ternary,
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final description = goal.description.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (goal.isCompleted) ...[
          Row(
            children: [
              AppText.small(
                'Completed',
                boldText: true,
                overflow: TextOverflow.ellipsis,
                colorType: AppColorType.textLight,
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 2, left: 4),
                child: AppIcon(
                  icon: Icons.check_rounded,
                  size: AppSpacing.md,
                  color: AppColorType.primary,
                ),
              ),
            ],
          ),
        ],

        if (goal.premadeGoalId != null) ...[
          AppText.small(
            'Premade Journey',
            colorType: AppColorType.textLight,
          ),
        ],

        AppText.body(
          goal.name,
          maxLines: 2,
          bigBody: true,
          boldText: true,
          overflow: TextOverflow.ellipsis,
        ),
        if (description.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.small(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            colorType: AppColorType.textLight,
          ),
        ],
        if (goal.premadeGoalId != null) ...[
          const SizedBox(height: AppSpacing.smx),
          AppProgressBar(
            value: goal.fullHierarchicalProgressFraction(
              context.read<GoalBloc>().state.premadeGoals,
            ),
            maxValue: 1,
            height: 12,
            showProgressDividers: false,
            trailingValue: true,
            useHpLikeColors: true,
            trailingValueAsPercentage: true,
            labelAbove: true,
            label: 'Completion Progress',
          ),
        ],
      ],
    );
  }
}

class _DaysRemainingSection extends StatelessWidget {
  const _DaysRemainingSection({required this.daysLeft});

  final int daysLeft;

  @override
  Widget build(BuildContext context) {
    final isOverdue = daysLeft < 0;
    final value = daysLeft.abs();
    final label = isOverdue
        ? (value == 1 ? 'day ago' : 'days ago')
        : daysLeft == 0
        ? 'today'
        : (value == 1 ? 'day left' : 'days left');

    return AppContainer(
      height: double.infinity,
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      roundBL: false,
      roundTL: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText.body(
            '$value',
            bigBody: true,
            boldText: true,
          ),
          AppText.small(label, colorType: AppColorType.textLight),
        ],
      ),
    );
  }
}
