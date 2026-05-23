import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/checklist/presentation/global_bloc/checklist_bloc.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/progress/app_progress_bar.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class ChecklistProgressBanner extends StatelessWidget {
  const ChecklistProgressBanner({
    super.key,
    this.allowGlow = true,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs,
    ),
  });

  final EdgeInsetsGeometry padding;
  final bool allowGlow;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChecklistBloc, ChecklistBlocState>(
      builder: (context, state) {
        final shouldShow =
            !state.hasCompletedChecklist &&
            state.status != ChecklistBlocStatus.loading &&
            state.items.isNotEmpty;

        return AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: shouldShow
              ? _buildBanner(context, state)
              : const SizedBox.shrink(),
        );
      },
    );
  }

  Widget _buildBanner(BuildContext context, ChecklistBlocState state) {
    final completedCount = state.items.where((item) => item.isCompleted).length;
    final totalCount = state.items.length;

    Widget banner = AppContainer(
      backgroundColor: AppColorType.container,
      onTap: () => const ChecklistRoute().push<void>(context),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          const AppIcon(
            icon: Icons.checklist_rounded,
            color: AppColorType.primary,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppText.small(
            'Getting Started',
            boldText: true,
            noPadding: true,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: AppProgressBar(
              value: completedCount.toDouble(),
              maxValue: totalCount.toDouble(),
              height: 10,
              showLabel: false,
              showProgressDividers: false,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          AppText.small(
            '$completedCount/$totalCount',
            colorType: AppColorType.textLight,
            noPadding: true,
          ),
          const SizedBox(width: AppSpacing.xxs),
          const AppIcon(
            icon: Icons.chevron_right,
            color: AppColorType.textLight,
            size: 18,
          ),
        ],
      ),
    );

    if (allowGlow && completedCount < 3) {
      final glowColor = Theme.of(context).extension<AppColors>()!.ternary;
      banner = banner
          .animate(onPlay: (controller) => controller.repeat(reverse: true))
          .custom(
            duration: const Duration(milliseconds: 2000),
            builder: (context, value, child) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.baseRadius),
                  boxShadow: [
                    BoxShadow(
                      color: glowColor.withValues(alpha: 0.3 + value * 0.4),
                      blurRadius: 3 + value * 0.5,
                      spreadRadius: value * 0.5,
                    ),
                  ],
                ),
                child: child,
              );
            },
          )
          .shimmer(
            duration: 2500.ms,
            delay: 500.ms,
            color: Colors.white.withValues(alpha: 0.02),
          );
    }

    return Padding(
      padding: padding,
      child: banner,
    );
  }
}
