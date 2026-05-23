import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/achievements/presentation/global_bloc/achievement_bloc.dart';
import 'package:scope/features/tasks/presentation/widgets/exp_amount.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class AchievementDetailPage extends StatelessWidget {
  const AchievementDetailPage({
    required this.definitionId,
    super.key,
  });

  final String definitionId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AchievementBloc, AchievementBlocState>(
      builder: (context, state) {
        final definition = state.definitions
            .where((d) => d.id == definitionId)
            .firstOrNull;

        if (definition == null) {
          return PageRoot(
            title: 'Achievement',
            body: Center(
              child: AppText.body(
                'Achievement not found',
                colorType: AppColorType.textLight,
              ),
            ),
          );
        }

        final isRevealed = definition.isRevealed;
        final isUnlocked = definition.isUnlocked;
        final unlockPercentage = state.unlockPercentages[definitionId];

        return PageRoot(
          title: isRevealed ? definition.name : '???',
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(
              top: AppSpacing.smx,
              bottom: AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageSection(definition, isRevealed: isRevealed),
                const SizedBox(height: AppSpacing.lg),
                _buildInfoSection(
                      definition,
                      isRevealed: isRevealed,
                      isUnlocked: isUnlocked,
                    )
                    .animate()
                    .fadeIn(
                      duration: 400.ms,
                      delay: 100.ms,
                      curve: Curves.easeOut,
                    )
                    .slideY(
                      begin: 0.05,
                      duration: 400.ms,
                      delay: 100.ms,
                      curve: Curves.easeOutCubic,
                    ),
                const SizedBox(height: AppSpacing.smx),
                _buildRewardsSection(definition)
                    .animate()
                    .fadeIn(
                      duration: 400.ms,
                      delay: 200.ms,
                      curve: Curves.easeOut,
                    )
                    .slideY(
                      begin: 0.05,
                      duration: 400.ms,
                      delay: 200.ms,
                      curve: Curves.easeOutCubic,
                    ),
                const SizedBox(height: AppSpacing.smx),
                _buildStatsSection(
                      definition,
                      isUnlocked: isUnlocked,
                      unlockPercentage: unlockPercentage,
                    )
                    .animate()
                    .fadeIn(
                      duration: 400.ms,
                      delay: 300.ms,
                      curve: Curves.easeOut,
                    )
                    .slideY(
                      begin: 0.05,
                      duration: 400.ms,
                      delay: 300.ms,
                      curve: Curves.easeOutCubic,
                    ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageSection(
    AchievementDefinition definition, {
    required bool isRevealed,
  }) {
    final image = isRevealed
        ? ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.baseRadius),
            child: Image.asset(
              definition.imagePath,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _buildPlaceholderImage(revealed: true);
              },
            ),
          )
        : _buildPlaceholderImage(revealed: false);

    return Center(
      child: image
          .animate()
          .fadeIn(duration: 500.ms, curve: Curves.easeOut)
          .scale(
            begin: const Offset(0.8, 0.8),
            duration: 500.ms,
            curve: Curves.easeOutBack,
          ),
    );
  }

  Widget _buildPlaceholderImage({required bool revealed}) {
    return AppContainer(
      backgroundColor: revealed
          ? AppColorType.ternaryTransparent
          : AppColorType.inputColor,
      width: double.infinity,
      height: 120,
      largeRadius: true,
      child: AppIcon(
        icon: revealed ? Icons.emoji_events : Icons.lock,
        size: 48,
        color: revealed ? AppColorType.ternary : AppColorType.textLight,
      ),
    );
  }

  Widget _buildInfoSection(
    AchievementDefinition definition, {
    required bool isRevealed,
    required bool isUnlocked,
  }) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppText.body(
                  isRevealed ? definition.name : '???',
                  boldText: true,
                  colorType: isUnlocked
                      ? AppColorType.textPrimary
                      : AppColorType.textLight,
                ),
              ),
              if (isUnlocked) ...[
                const SizedBox(width: AppSpacing.sm),
                const AppIcon(
                  icon: Icons.check_circle,
                  color: AppColorType.primary,
                ),
              ],
            ],
          ),
          AppText.medium(
            isRevealed ? definition.description : 'Secret achievement',
            colorType: AppColorType.textLight,
          ),
          if (definition.isSecret && isRevealed) ...[
            const SizedBox(height: AppSpacing.smx),
            AppContainer(
              backgroundColor: AppColorType.primaryTransparent,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(
                    icon: Icons.visibility_off_rounded,
                    color: AppColorType.primary,
                    size: 14,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  AppText.small(
                    'Secret Achievement',
                    boldText: true,
                    colorType: AppColorType.primary,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRewardsSection(AchievementDefinition definition) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.card_giftcard_rounded,
                color: AppColorType.primary,
                size: AppSpacing.mdx,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body('Rewards', boldText: true),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (definition.goldReward > 0)
            GoldAmount(
              customGoldAmount: definition.goldReward,
              customLabel: AppText.body(
                '${definition.goldReward} Gold',
              ),
            ),
          if (definition.goldReward > 0 && definition.expReward > 0)
            const SizedBox(height: AppSpacing.xs),
          if (definition.expReward > 0)
            ExpAmount(
              customLabel: AppText.body(
                '${definition.expReward} XP',
              ),
            ),
          if (definition.goldReward == 0 && definition.expReward == 0)
            AppText.medium(
              'No rewards',
              colorType: AppColorType.textLight,
            ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(
    AchievementDefinition definition, {
    required bool isUnlocked,
    required double? unlockPercentage,
  }) {
    return AppContainer(
      backgroundColor: AppColorType.container,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.analytics_outlined,
                color: AppColorType.primary,
                size: AppSpacing.mdx,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body('Statistics', boldText: true),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppProgressBar(
            value: unlockPercentage ?? 0,
            maxValue: 100,
            label: 'Unlock rate',
            labelAbove: true,
            trailingValue: true,
            height: 15,
            trailingValueAsPercentage: true,
            showProgressDividers: false,
            foregroundColor: AppColorType.ternaryDeep,
            backgroundColor: AppColorType.black,
            customLabel: Row(
              children: [
                AppText.small(
                  'Users who unlocked this',
                  boldText: true,
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          if (isUnlocked && definition.unlockedAt != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                const AppIcon(
                  icon: Icons.calendar_today_rounded,
                  color: AppColorType.textLight,
                  size: AppSpacing.md,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: AppText.medium(
                    'Unlocked on ${definition.unlockedAt!.toReadableDate()}',
                    colorType: AppColorType.textLight,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
