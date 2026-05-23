import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/checklist/presentation/global_bloc/checklist_bloc.dart';
import 'package:scope/features/tasks/presentation/widgets/exp_amount.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/progress/app_progress_bar.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class ChecklistPage extends StatelessWidget {
  const ChecklistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Getting Started',
      body: BlocBuilder<ChecklistBloc, ChecklistBlocState>(
        builder: (context, state) {
          if (state.status == ChecklistBlocStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.items.isEmpty) {
            return Center(
              child: AppText.body('No checklist items available.'),
            );
          }

          final completedCount = state.items
              .where((item) => item.isCompleted)
              .length;
          final totalCount = state.items.length;

          return SingleChildScrollView(
            padding: const EdgeInsets.only(
              top: AppSpacing.smx,
              bottom: AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProgressSection(completedCount, totalCount),
                const SizedBox(height: AppSpacing.lg),
                ...state.items.map(_buildItemRow),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressSection(int completedCount, int totalCount) {
    return AppProgressBar(
      value: completedCount.toDouble(),
      maxValue: totalCount.toDouble(),
      label: 'Progress',
      labelAbove: true,
      trailingValue: true,
      height: 15,
      showProgressDividers: false,
      backgroundColor: AppColorType.black,
      customLabel: Row(
        children: [
          const AppIcon(
            icon: Icons.checklist_rounded,
            size: AppSpacing.mdx,
            color: AppColorType.primary,
          ),
          const SizedBox(width: AppSpacing.xs),
          AppText.small(
            'Completed',
            boldText: true,
            colorType: AppColorType.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildItemRow(ChecklistItem item) {
    final isCompleted = item.isCompleted;
    final definition = checklistDefinitions[item.itemType];

    return Builder(
      builder: (context) {
        return AppContainer(
          margin: const EdgeInsets.only(bottom: AppSpacing.sm),
          backgroundColor: AppColorType.containerDark,
          onTap: () {
            ChecklistItemDetailRoute(
              itemType: item.itemType.name,
            ).push<void>(context);
          },
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            children: [
              AppIcon(
                icon: isCompleted
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isCompleted
                    ? AppColorType.progressGreen
                    : AppColorType.textLight,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.body(
                        item.itemType.displayLabel,
                      ),
                      if (definition != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        _buildRewardChips(
                          definition,
                          isCompleted: isCompleted,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              const AppIcon(
                icon: Icons.chevron_right,
                color: AppColorType.textLight,
                size: 18,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRewardChips(
    ChecklistItemDefinition definition, {
    required bool isCompleted,
  }) {
    return Row(
      children: [
        if (definition.goldReward > 0) ...[
          GoldAmount(
            customGoldAmount: definition.goldReward,
            coinSize: 14,
            customLabel: AppText.medium(
              '${definition.goldReward}',
              colorType: AppColorType.textLight,
            ),
          ),
        ],
        if (definition.expReward > 0) ...[
          const SizedBox(width: AppSpacing.sm),
          ExpAmount(
            customLabel: AppText.medium(
              '${definition.expReward}',
              colorType: AppColorType.textLight,
            ),
          ),
        ],
      ],
    );
  }
}
