import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope/app/ui/widgets/brand_logo.dart';
import 'package:scope_design/scope_design.dart';

class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Column(
        children: [
          const BrandLogo(
            width: 120,
            height: 120,
          ).animate().fade(duration: 400.ms),

          const SizedBox(height: AppSpacing.lg),

          AppText.heading(
                fontFamily: AppFontFamily.eightBitDragon,
                'Scope RPG',
                textAlign: TextAlign.center,
                color: AppColorType.secondary,
                noPadding: true,
              )
              .animate()
              .fade(delay: 250.ms, duration: 500.ms)
              .slideY(begin: 0.3, delay: 250.ms, duration: 500.ms),

          const SizedBox(height: AppSpacing.sm),

          AppText.body(
                'Make your life feel like an RPG adventure',
                textAlign: TextAlign.center,
                colorType: AppColorType.textLight,
                noPadding: true,
              )
              .animate()
              .fade(delay: 400.ms, duration: 500.ms)
              .slideY(begin: 0.2, delay: 400.ms, duration: 500.ms),

          const SizedBox(height: AppSpacing.xl),

          ..._buildValueProps(context),
        ],
      ),
    );
  }

  List<Widget> _buildValueProps(BuildContext context) {
    final items = [
      _ValuePropItem(
        imagePath: 'lib/app/assets/images/decorations/tree.png',
        title: 'Build Powerful Habits',
        description:
            'Build habits, track streaks, and grow your stats! Each habit is your companion you level up and take into dungeons.',
        color: AppColorType.primary,
      ),
      _ValuePropItem(
        imagePath: 'lib/app/assets/images/decorations/map.png',
        title: 'Achieve Your Goals',
        description:
            'Set goals, break them into tasks and milestones, and see your progress clearly. Or try out premade goals to get started.',
        color: AppColorType.secondary,
      ),
      _ValuePropItem(
        imagePath: 'lib/app/assets/images/decorations/mage.png',
        title: 'Level up your character',
        description:
            'Choose your class, collect equipment, and see your character grow strong as you complete tasks and build habits.',
        color: AppColorType.ternary,
      ),

      _ValuePropItem(
        imagePath: 'lib/app/assets/images/decorations/shield.png',
        title: 'Privacy without compromise',
        description:
            "Your life, your data. We don't collect anything. All your data are secured with end-to-end encryption and stored on your device, with encrypted online backups.",
        color: AppColorType.primaryDeep,
      ),

      _ValuePropItem(
        imagePath: 'lib/app/assets/images/decorations/books.png',
        title: 'Try guided journaling',
        description:
            'Try guided or free journaling to reflect on your progress. Get topic suggestions based on the habits, tasks and goals you worked on.',
        color: AppColorType.primaryDeep,
      ),

      _ValuePropItem(
        imagePath: 'lib/app/assets/images/decorations/swords.png',
        title: 'Team up with friends',
        description:
            'Stay consistent and rise to the top of the leaderboards with your friends. Or beat them in the Arena. Thats up to you.',
        color: AppColorType.primaryDeep,
      ),
    ];

    return items.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final delay = (550 + index * 150).ms;

      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.smx),
        child:
            AppContainer(
                  backgroundColor: AppColorType.container,
                  largeRadius: true,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        item.imagePath,
                        width: 60,
                        height: 60,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText.body(
                              item.title,
                              boldText: true,
                              noPadding: true,
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            AppText.medium(
                              item.description,
                              colorType: AppColorType.textLight,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
                .animate()
                .fade(delay: delay, duration: 400.ms)
                .slideX(begin: -0.15, delay: delay, duration: 400.ms),
      );
    }).toList();
  }
}

class _ValuePropItem {
  _ValuePropItem({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.color,
  });

  final String imagePath;
  final String title;
  final String description;
  final AppColorType color;
}
