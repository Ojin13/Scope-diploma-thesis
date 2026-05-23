import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/widgets/habit_banner_image.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class CustomPremadeHabitCard extends StatelessWidget {
  const CustomPremadeHabitCard({
    required this.customHabit,
    required this.userAlreadyHasHabit,
    super.key,
  });

  final CustomPremadeHabitDto customHabit;
  final bool userAlreadyHasHabit;

  void _navigateToDetailPage(BuildContext context) {
    PremadeHabitDetailRoute(
      premadeHabitId: customHabit.id,
      isFromCache: true,
    ).push<void>(context);
  }

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () => _navigateToDetailPage(context),
      backgroundColor: AppColorType.containerDark,
      child: Row(
        children: [
          SizedBox(
            width: 120,
            height: 150,
            child: HabitBannerImage(
              habitId: customHabit.id,
              customBannerImageFilename: customHabit.customBannerImageFilename,
              roundTL: true,
              roundBL: true,
              largeRadius: true,
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 150,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.smx),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.small(
                      '${customHabit.categoryType.displayName} Category',
                      colorType: AppColorType.textLight,
                      maxLines: 1,
                      boldText: true,
                      overflow: TextOverflow.ellipsis,
                    ),
                    AppText.body(
                      customHabit.name,
                      colorType: AppColorType.textPrimary,
                      boldText: true,
                      maxLines: 1,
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
                          '${customHabit.numberOfUsers} Follower${customHabit.numberOfUsers != 1 ? 's' : ''}',
                          colorType: AppColorType.textLight,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: AppButton.smallPrimary(
                          text: userAlreadyHasHabit ? 'Detail' : 'Add habit',
                          icon: userAlreadyHasHabit
                              ? Icons.chevron_right_rounded
                              : Icons.add_rounded,
                          smallText: true,
                          onPressed: () => _navigateToDetailPage(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
