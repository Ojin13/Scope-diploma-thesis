import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/widgets/habit_banner_image.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class PremadeHabitCard extends StatelessWidget {
  const PremadeHabitCard({
    required this.premadeHabit,
    required this.userAlreadyHasHabit,
    super.key,
  });

  final PremadeHabit premadeHabit;
  final bool userAlreadyHasHabit;
  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () {
        PremadeHabitDetailRoute(
          premadeHabitId: premadeHabit.id,
          isFromCache: false,
        ).push<void>(context);
      },
      backgroundColor: AppColorType.containerDark,
      largeRadius: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            flex: 2,
            child: premadeHabit.author != null
                ? HabitBannerImage(
                    habitId: premadeHabit.id,
                    bannerImageLocalPath: premadeHabit.bannerImageLocalPath,
                    customBannerImageFilename:
                        premadeHabit.customBannerImageFilename,
                    roundTR: true,
                    roundTL: true,
                    largeRadius: true,
                  )
                : AppContainer(
                    backgroundColor: AppColorType.black,
                    roundBL: false,
                    roundBR: false,
                    largeRadius: true,
                    child: Center(
                      child: AppIcon(
                        icon: HabitIconService.getIconData(
                          premadeHabit.habitIcon,
                        ),
                        size: AppSpacing.xxl,
                        color: premadeHabit.isBadHabit
                            ? AppColorType.error
                            : AppColorType.ternary,
                      ),
                    ),
                  ),
          ),

          // Text section at the bottom
          Flexible(
            flex: 3,
            child: AppContainer(
              backgroundColor: AppColorType.containerDark,
              padding: const EdgeInsets.all(AppSpacing.sm),
              roundTL: false,
              roundTR: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.small(
                    '${premadeHabit.categoryType.displayName} Category',
                    colorType: AppColorType.textLight,
                    maxLines: 1,
                    boldText: true,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppSpacing.xxs),

                  AppText.medium(
                    premadeHabit.name,
                    colorType: AppColorType.textPrimary,
                    boldText: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      const AppIcon(
                        icon: Icons.person_rounded,
                        size: 16,
                        color: AppColorType.primary,
                      ),

                      AppText.small(
                        '${premadeHabit.numberOfUsers} Follower${premadeHabit.numberOfUsers != 1 ? 's' : ''}',
                        colorType: AppColorType.textLight,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),

                  const Spacer(),

                  AppButton.smallPrimary(
                    text: userAlreadyHasHabit ? 'Detail' : 'Set-up habit',
                    icon: userAlreadyHasHabit
                        ? Icons.chevron_right_rounded
                        : Icons.add_rounded,
                    fullWidth: true,
                    smallText: true,
                    onPressed: () {
                      PremadeHabitDetailRoute(
                        premadeHabitId: premadeHabit.id,
                        isFromCache: false,
                      ).push<void>(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
