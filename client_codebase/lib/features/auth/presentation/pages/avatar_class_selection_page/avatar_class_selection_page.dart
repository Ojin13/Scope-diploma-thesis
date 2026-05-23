import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/auth/presentation/pages/avatar_class_selection_page/cubit/avatar_class_selection_cubit.dart';
import 'package:scope/features/auth/presentation/pages/avatar_class_selection_page/cubit/avatar_class_selection_state.dart';
import 'package:scope/features/auth/presentation/pages/avatar_class_selection_page/widgets/carousel_class_card.dart';
import 'package:scope/features/auth/presentation/pages/avatar_class_selection_page/widgets/class_option.dart';
import 'package:scope/features/profile/domain/services/profile_facade.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_design/scope_design.dart';

class AvatarClassSelectionPage extends StatelessWidget {
  const AvatarClassSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AvatarClassSelectionCubit(getIt<ProfileFacade>()),
      child: BlocListener<AvatarClassSelectionCubit, AvatarClassSelectionState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        listener: (context, state) {
          if (state.status == AvatarClassSelectionStatus.completed) {
            const NotificationPermissionRoute().go(context);
          } else if (state.status == AvatarClassSelectionStatus.error) {
            getIt<SnackBarService>().showSnackBar(
              message: 'Failed to save class selection. Please try again.',
              type: SnackBarType.error,
            );
          }
        },
        child: PopScope(
          canPop: false,
          child: Scaffold(
            backgroundColor: Theme.of(
              context,
            ).extension<AppColors>()!.getColor(AppColorType.backgroundColor),
            body: const SafeArea(
              child: _ClassSelectionBody(),
            ),
          ),
        ),
      ),
    );
  }
}

class _ClassSelectionBody extends StatefulWidget {
  const _ClassSelectionBody();

  @override
  State<_ClassSelectionBody> createState() => _ClassSelectionBodyState();
}

class _ClassSelectionBodyState extends State<_ClassSelectionBody> {
  static const _assetBasePath = 'lib/app/assets/images/avatar_classes';

  static const _classOptions = [
    ClassOption(
      avatarClass: AvatarClass.wizard,
      label: 'Wizard',
      archetype: 'Arcane Mage',
      color: AppColorType.secondary,
      imagePath: '$_assetBasePath/wizard_profile.png',
      perks: [
        ClassPerk(
          icon: Icons.auto_awesome_rounded,
          text: '20% bonus to all magic damage',
        ),
        ClassPerk(
          icon: Icons.shield_moon_rounded,
          text: '20% magic damage reduction floor',
        ),
        ClassPerk(
          icon: Icons.flash_on_rounded,
          text: 'Attacks bypass physical armor entirely',
        ),
        ClassPerk(
          icon: Icons.warning_amber_rounded,
          text: 'Lowest HP pool - vulnerable to physical hits',
        ),
      ],
      irlTagline: 'For the curious minds and lifelong learners.',
      irlDescription:
          'The curious minds and lifelong learners. If you love understanding how things work, enjoy reading, researching, or solving puzzles - the Wizard is your class. You believe knowledge is the ultimate power and prefer a clever strategy over brute force.',
    ),
    ClassOption(
      avatarClass: AvatarClass.knight,
      label: 'Knight',
      archetype: 'Heroic Defender',
      color: AppColorType.primary,
      imagePath: '$_assetBasePath/knight_profile.png',
      perks: [
        ClassPerk(
          icon: Icons.shield_rounded,
          text: '20% physical damage reduction floor',
        ),
        ClassPerk(
          icon: Icons.favorite_rounded,
          text: 'Highest HP pool of all classes',
        ),
        ClassPerk(
          icon: Icons.security_rounded,
          text: 'Can parry physical attacks (15% minimum chance)',
        ),
        ClassPerk(
          icon: Icons.shield_moon_rounded,
          text: '5% base magic resistance from heavy armor',
        ),
      ],
      irlTagline: 'For the disciplined and resilient.',
      irlDescription:
          'The disciplined and resilient. You thrive on routine, show up every day, and value consistency over flash. Early risers, gym regulars, people who keep their commitments no matter what - the Knight is built for those who endure.',
    ),
    ClassOption(
      avatarClass: AvatarClass.archer,
      label: 'Archer',
      archetype: 'Precision Marksman',
      color: AppColorType.ternary,
      imagePath: '$_assetBasePath/archer_profile.png',
      perks: [
        ClassPerk(
          icon: Icons.gps_fixed_rounded,
          text: 'Arrows ignore 30% of enemy armor',
        ),
        ClassPerk(
          icon: Icons.bolt_rounded,
          text: 'Critical hits deal 2.5x damage (vs 1.5x standard)',
        ),
        ClassPerk(
          icon: Icons.directions_run_rounded,
          text: '12% base dodge chance from ranged positioning',
        ),
      ],
      irlTagline: 'For the focused and goal-driven.',
      irlDescription:
          'The focused and goal-driven. You pick a target and hit it - no wasted effort. Planners, strategists, and perfectionists who believe precision beats volume. If you set clear goals and pursue them relentlessly, you are an Archer.',
    ),
    ClassOption(
      avatarClass: AvatarClass.rogue,
      label: 'Rogue',
      archetype: 'Shadow Assassin',
      color: AppColorType.textLight,
      imagePath: '$_assetBasePath/rogue_profile.png',
      perks: [
        ClassPerk(
          icon: Icons.directions_run_rounded,
          text: '20% base dodge chance',
        ),
        ClassPerk(
          icon: Icons.bolt_rounded,
          text: 'Critical hits deal 1.75x damage (vs 1.5x standard)',
        ),
        ClassPerk(
          icon: Icons.casino_rounded,
          text: 'Starts with bonus Luck for higher crit chance',
        ),
      ],
      irlTagline: 'For the adaptable improvisers.',
      irlDescription:
          'The adaptable and resourceful. You think on your feet, juggle multiple things at once, and find creative shortcuts others miss. Jack-of-all-trades who rely on wit and agility rather than raw power - if you improvise more than you plan, the Rogue fits you.',
    ),
  ];

  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.78);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AvatarClassSelectionCubit>().setSelectedClass(
        _classOptions[0].avatarClass,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AvatarClassSelectionCubit, AvatarClassSelectionState>(
      builder: (context, state) {
        return Column(
          children: [
            const SizedBox(height: AppSpacing.md),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                children: [
                  AppText.title(
                        'What would be your real-life character class?',
                        textAlign: TextAlign.center,
                      )
                      .animate()
                      .fade(delay: 100.ms, duration: 500.ms)
                      .slideY(begin: 0.3, delay: 100.ms, duration: 500.ms),

                  const SizedBox(height: AppSpacing.sm),

                  AppText.medium(
                        'Class determines your play-style and\nstarting attributes for your avatar.',
                        textAlign: TextAlign.center,
                        colorType: AppColorType.textLight,
                      )
                      .animate()
                      .fade(delay: 100.ms, duration: 500.ms)
                      .slideY(begin: 0.35, delay: 100.ms, duration: 500.ms),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            Expanded(
              child:
                  PageView.builder(
                        controller: _pageController,
                        itemCount: _classOptions.length,
                        onPageChanged: (index) {
                          setState(() => _currentPage = index);
                          context
                              .read<AvatarClassSelectionCubit>()
                              .setSelectedClass(
                                _classOptions[index].avatarClass,
                              );
                        },
                        itemBuilder: (context, index) {
                          final option = _classOptions[index];
                          final isCentered = index == _currentPage;
                          return CarouselClassCard(
                            option: option,
                            isCentered: isCentered,
                          );
                        },
                      )
                      .animate()
                      .fade(delay: 400.ms, duration: 600.ms)
                      .slideX(begin: 0.15, delay: 400.ms, duration: 600.ms),
            ),

            const SizedBox(height: AppSpacing.md),

            AppPageDotIndicator(
              currentPage: _currentPage,
              totalPages: _classOptions.length,
            ).animate().fade(delay: 500.ms, duration: 400.ms),

            const SizedBox(height: AppSpacing.lg),

            Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: AppButton.largePrimary(
                    text: 'Select class',
                    disabled: state.status == AvatarClassSelectionStatus.saving,
                    isLoading:
                        state.status == AvatarClassSelectionStatus.saving,
                    onPressed: () {
                      context
                          .read<AvatarClassSelectionCubit>()
                          .confirmSelection();
                    },
                  ),
                )
                .animate()
                .fade(delay: 600.ms, duration: 500.ms)
                .slideY(begin: 0.3, delay: 600.ms, duration: 500.ms),

            const SizedBox(height: AppSpacing.xl),
          ],
        );
      },
    );
  }
}
