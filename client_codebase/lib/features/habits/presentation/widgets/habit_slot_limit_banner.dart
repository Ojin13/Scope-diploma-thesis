import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/habits/presentation/pages/habit_list_page/bloc/habit_timeline_bloc.dart';
import 'package:scope_core/services/experience_service.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitSlotLimitBanner extends StatelessWidget {
  const HabitSlotLimitBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final allHabits = context.watch<HabitTimelineBloc>().state.allHabits;
    final currentUser = context.watch<AuthBloc>().state.currentUser;
    final level = ExperienceService.calculateLevelFromExperience(
      currentUser?.expAmount ?? 0,
    );
    final limit = ExperienceService.getHabitSlotLimit(level);

    if (limit == null || allHabits.length < limit) {
      return const SizedBox.shrink();
    }

    final nextUnlockLevel = ExperienceService.getNextSlotUnlockLevel(level);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: AppContainer(
        backgroundColor: AppColorType.ternaryTransparent,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            const AppIcon(
              icon: Icons.lock_outline_rounded,
              color: AppColorType.progressOrange,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(
                    'Habit Limit Reached',
                    boldText: true,
                    colorType: AppColorType.progressOrange,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  AppText.small(
                    'Reach Level $nextUnlockLevel to unlock more habit slots ($limit/$limit used).',
                    colorType: AppColorType.progressOrange,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  AppText.small(
                    "Don't rush it. Creating too many habits right from the start is proven to decrease your chances of sticking to them.",
                    colorType: AppColorType.progressOrange,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
