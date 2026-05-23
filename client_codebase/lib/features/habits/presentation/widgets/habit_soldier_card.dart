import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/widgets/habit_experience_progress.dart';
import 'package:scope/features/soldiers/domain/services/soldier_class_service.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_design/scope_design.dart';

class HabitSoldierCard extends StatelessWidget {
  const HabitSoldierCard({required this.habit, super.key});

  final Habit habit;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () {
        SoldierDetailRoute(habitId: habit.id).push<void>(context);
      },
      backgroundColor: AppColorType.containerDark,
      padding: const EdgeInsets.all(AppSpacing.smx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Row(
                          children: [
                            AppText.body(
                              habit.isBadHabit
                                  ? '${habit.categoryType.displayName} Demon'
                                  : SoldierClassService.getName(
                                      habit.categoryType.soldierClass,
                                    ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              colorType: AppColorType.textPrimary,
                              fontFamily: AppFontFamily.eightBitDragon,
                            ),

                            const SizedBox(width: AppSpacing.xs),

                            Image.asset(
                              habit.isBadHabit
                                  ? SoldierStatsService.getDemonImagePath(
                                      habit.categoryType,
                                    )
                                  : SoldierStatsService.getImagePath(
                                      habit.categoryType.soldierClass,
                                      habit.getHabitLevel(),
                                    ),
                              width: 24,
                              height: 24,
                            ),
                          ],
                        ),

                        const Padding(
                          padding: EdgeInsets.only(
                            left: AppSpacing.xs,
                            right: AppSpacing.sm,
                          ),
                          child: SizedBox(
                            width: AppSpacing.md,
                            child: Divider(),
                          ),
                        ),

                        AppText.medium(
                          'Level ${habit.getHabitLevel()}',
                          colorType: AppColorType.textLight,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.xs),

          AppProgressBar(
            value: habit.hpPercentage.toDouble(),
            maxValue: 100,
            height: 16,
            trailingValueAsPercentage: true,
            useHpLikeColors: !habit.isBadHabit,
            foregroundColor: habit.isBadHabit
                ? AppColorType.progressRed
                : AppColorType.primary,
            labelAbove: true,
            customLabel: Row(
              children: [
                AppText.medium(
                  habit.isBadHabit ? 'Demon Health' : 'Health',
                  colorType: AppColorType.textLight,
                ),
                const SizedBox(width: AppSpacing.xxs),
                AppTooltip(
                  message: habit.isBadHabit
                      ? 'The bad habits gain HP when you complete them, and lose HP when you avoid doing them. To get rid of bad habit, reduce its HP to 0%.'
                      : 'You gain habit HP by completing good habits regularly. You lose HP by missing completions. Keep your habits healthy.',
                  iconColor: AppColorType.textLight,
                ),
              ],
            ),
            trailingValue: true,
            numberOfDividers: 0,
          ),

          const SizedBox(height: AppSpacing.xs),
          HabitExperienceProgress(
            habit: habit,
          ),

          const SizedBox(height: AppSpacing.md),

          AppButton.smallPrimary(
            text: 'Habit Companion',
            icon: Icons.chevron_right_rounded,
            iconOnRight: true,
            iconSize: AppSpacing.mdx,
            fullWidth: true,
            smallText: true,
            backgroundColor: AppColorType.transparent,
            showBorder: true,
            borderColor: AppColorType.textDark,
            textColor: AppColorType.textLight,
            onPressed: () {
              SoldierDetailRoute(habitId: habit.id).push<void>(context);
            },
          ),
        ],
      ),
    );
  }
}
