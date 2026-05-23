import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/widgets/completion_button_detail.dart';
import 'package:scope/features/habits/presentation/widgets/habit_timer_pill.dart';
import 'package:scope/features/soldiers/domain/services/soldier_class_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/counter/app_number_counter.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class HabitCard extends StatelessWidget {
  const HabitCard({
    required this.habitInTime,
    required this.logTime,
    super.key,
    this.showCompletionButton = true,
  });
  final HabitWithStatus habitInTime;
  final DateTime logTime;
  final bool showCompletionButton;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () {
        HabitDetailRoute(habitId: habitInTime.habit.id).push<void>(context);
      },

      minHeight: 80,
      largeRadius: true,
      backgroundColor: AppColorType.containerDark,
      child: IntrinsicHeight(
        child: Row(
          children: [
            _buildIconSection(),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: AppSpacing.xs),
                          AppText.body(
                            habitInTime.habit.name,
                            boldText: true,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          const SizedBox(height: AppSpacing.xs),
                          AppProgressBar(
                            value: habitInTime.habit.hpPercentage.toDouble(),
                            maxValue: 100,
                            height: 10,
                            useHpLikeColors: true,
                            labelAbove: true,
                            labelColor: AppColorType.textLight,
                            customLabel: _buildCustomHpCounter(context),
                            borderColor: AppColorType.containerDark,
                            numberOfDividers: 4,
                          ),

                          if (!habitInTime.habit.isBadHabit) ...[
                            const SizedBox(height: AppSpacing.sm),
                            Row(
                              children: [
                                const AppIcon(
                                  icon: Icons.shield,
                                  size: 16,
                                  color: AppColorType.textLight,
                                ),
                                const SizedBox(width: AppSpacing.xs + 2),
                                AppText.medium(
                                  'Level ${habitInTime.habit.getHabitLevel()} ${SoldierClassService.getName(habitInTime.habit.categoryType.soldierClass)} Class',
                                  colorType: AppColorType.textLight,
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: TextOverflow.fade,
                                ),
                              ],
                            ),

                            if (habitInTime.habitStatus.currentStreak >= 2) ...[
                              const SizedBox(height: AppSpacing.sm),
                              Row(
                                children: [
                                  const AppIcon(
                                    icon: Icons.local_fire_department,
                                    size: 18,
                                    color: AppColorType.textLight,
                                  ),
                                  const SizedBox(width: AppSpacing.xs),
                                  AppText.medium(
                                    '${habitInTime.getCurrentStreakText()} streak',
                                    maxLines: 1,
                                    softWrap: false,
                                    overflow: TextOverflow.fade,
                                    colorType: AppColorType.textLight,
                                  ),
                                ],
                              ),
                            ],
                          ] else ...[
                            const SizedBox(height: AppSpacing.sm),
                            Row(
                              children: [
                                const AppIcon(
                                  icon: Icons.gpp_bad_rounded,
                                  size: 18,
                                  color: AppColorType.textLight,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                AppText.medium(
                                  '${habitInTime.habit.categoryType.displayName} Demon',
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: TextOverflow.fade,
                                  colorType: AppColorType.textLight,
                                ),
                              ],
                            ),

                            if (habitInTime.habit.getDaysSinceLastCompletion() >
                                0) ...[
                              const SizedBox(height: AppSpacing.sm),
                              Row(
                                children: [
                                  const AppIcon(
                                    icon: Icons.local_fire_department,
                                    size: 18,
                                    color: AppColorType.textLight,
                                  ),
                                  const SizedBox(width: AppSpacing.xs),
                                  AppText.medium(
                                    '${habitInTime.habit.getDaysSinceLastCompletion().clamp(0, double.infinity)} day${habitInTime.habit.getDaysSinceLastCompletion() > 1 ? 's' : ''} absent',
                                    maxLines: 1,
                                    softWrap: false,
                                    overflow: TextOverflow.fade,
                                    colorType: AppColorType.textLight,
                                  ),
                                ],
                              ),
                            ],
                          ],
                          HabitTimerPill.text(habitId: habitInTime.habit.id),
                        ],
                      ),
                    ),
                    if (showCompletionButton) ...[
                      const SizedBox(width: AppSpacing.md),
                      CompletionButtonDetail(
                        habitInTime: habitInTime,
                        logTime: logTime,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomHpCounter(BuildContext context) {
    return Row(
      children: [
        AppText.small(
          'Health: ',
          colorType: AppColorType.textLight,
          boldText: true,
        ),
        Padding(
          padding: const EdgeInsetsGeometry.only(bottom: 1),
          child: AppNumberCounter(
            value: habitInTime.habit.hpPercentage,
            textStyle: AppTextStyles.small.copyWith(
              color: Theme.of(
                context,
              ).extension<AppColors>()?.getColor(AppColorType.textLight),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsGeometry.only(bottom: 1),
          child: AppText.small('%', colorType: AppColorType.textLight),
        ),
      ],
    );
  }

  Widget _buildIconSection() {
    const double sectionWidth = 50;

    return AppContainer(
      minWidth: sectionWidth,
      height: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.sm),
      backgroundColor: habitInTime.habit.isBadHabit
          ? AppColorType.errorTransparent
          : AppColorType.black,
      roundBR: false,
      roundTR: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
        child: AppIcon(
          icon: HabitIconService.getIconData(habitInTime.habit.habitIcon),
          size: sectionWidth - AppSpacing.sm,
          color: AppColorType.ternary,
        ),
      ),
    );
  }
}
