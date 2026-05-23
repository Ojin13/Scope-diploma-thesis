import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/checklist/presentation/global_bloc/checklist_bloc.dart';
import 'package:scope/features/tasks/presentation/widgets/exp_amount.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class ChecklistItemDetailPage extends StatelessWidget {
  const ChecklistItemDetailPage({
    required this.itemType,
    super.key,
  });

  final ChecklistItemType itemType;

  @override
  Widget build(BuildContext context) {
    final definition = checklistDefinitions[itemType];

    return BlocBuilder<ChecklistBloc, ChecklistBlocState>(
      builder: (context, state) {
        final item = state.items
            .where((item) => item.itemType == itemType)
            .firstOrNull;

        final isCompleted = item?.isCompleted ?? false;

        return PageRoot(
          title: 'Checklist Detail',
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(
              top: AppSpacing.smx,
              bottom: AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatusSection(isCompleted),
                const SizedBox(height: AppSpacing.smx),
                _buildDescriptionSection(),
                if (definition != null) ...[
                  const SizedBox(height: AppSpacing.smx),
                  _buildRewardsSection(definition),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusSection(bool isCompleted) {
    return AppContainer(
      backgroundColor: isCompleted
          ? AppColorType.primaryTransparent
          : AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          AppIcon(
            icon: itemType.displayIcon,
            color: isCompleted ? AppColorType.primary : AppColorType.secondary,
            size: 32,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  itemType.displayLabel,
                  boldText: true,
                ),
                const SizedBox(height: AppSpacing.xxs),
                AppText.small(
                  isCompleted ? 'Completed' : 'Not yet completed',
                  colorType: isCompleted
                      ? AppColorType.primary
                      : AppColorType.textLight,
                  boldText: isCompleted,
                ),
              ],
            ),
          ),
          AppIcon(
            icon: isCompleted
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: isCompleted ? AppColorType.primary : AppColorType.textLight,
            size: 28,
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppText.body('How to complete', boldText: true),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.medium(
            itemType.displayDescription,
            colorType: AppColorType.textLight,
          ),
        ],
      ),
    );
  }

  Widget _buildRewardsSection(ChecklistItemDefinition definition) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppText.body('Rewards', boldText: true),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (definition.goldReward > 0) ...[
            GoldAmount(
              customGoldAmount: definition.goldReward,
              customLabel: AppText.body(
                '${definition.goldReward} Gold',
              ),
            ),
          ],

          if (definition.expReward > 0) ...[
            const SizedBox(height: AppSpacing.xs),
            ExpAmount(
              customLabel: AppText.body(
                '${definition.expReward} Experience',
              ),
            ),
          ],
        ],
      ),
    );
  }
}
