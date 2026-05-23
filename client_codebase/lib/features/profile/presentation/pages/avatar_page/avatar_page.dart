import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/app/services/crop_config.dart';
import 'package:scope/app/services/image_picker_service.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/app/ui/widgets/identity_attribute_allocation_section.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/battle/domain/services/equipment_stats_aggregator.dart';
import 'package:scope/features/habits/domain/services/experience_service.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/presentation/widgets/game_stat_card.dart';
import 'package:scope/features/inventory/presentation/widgets/paper_doll_layout.dart';
import 'package:scope/features/inventory/presentation/widgets/real_life_stat_expansion_list.dart';
import 'package:scope/features/inventory/presentation/widgets/slot_selection_sheet.dart';
import 'package:scope/features/leaderboard/presentation/global_bloc/user_rank_cubit.dart';
import 'package:scope/features/profile/domain/models/user_level.dart';
import 'package:scope/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:scope/features/profile/presentation/pages/avatar_page/bloc/avatar_detail_bloc.dart';
import 'package:scope/features/profile/presentation/pages/avatar_page/equipment_bloc/equipment_bloc.dart';
import 'package:scope/features/profile/presentation/widgets/app_circle_avatar.dart';
import 'package:scope/features/profile/presentation/widgets/stats_radar_chart.dart';
import 'package:scope/features/profile/presentation/widgets/user_level_progress.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<EquipmentBloc>()
                ..add(const EquipmentBlocEvent.watchEquipment()),
        ),
        BlocProvider(
          create: (_) =>
              getIt<AvatarDetailBloc>()
                ..add(const AvatarDetailBlocEvent.watchAvatar()),
        ),
        BlocProvider(create: (_) => getIt<ProfileBloc>()),
      ],
      child: BlocBuilder<EquipmentBloc, EquipmentBlocState>(
        builder: (context, equipState) {
          return BlocBuilder<AvatarDetailBloc, AvatarDetailBlocState>(
            builder: (context, avatarState) {
              return PageRoot(
                title: 'Your Avatar',
                actions: const [
                  Padding(
                    padding: EdgeInsets.only(right: AppSpacing.md),
                    child: Center(child: GoldAmount()),
                  ),
                ],
                body: _buildBody(context, equipState, avatarState),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    EquipmentBlocState equipState,
    AvatarDetailBlocState avatarState,
  ) {
    if (equipState.blocStatus == EquipmentBlocStatus.initial ||
        equipState.blocStatus == EquipmentBlocStatus.loading ||
        avatarState.blocStatus == AvatarDetailBlocStatus.loading) {
      return const Center(
        child: AppLoader(loadingMessage: 'Loading equipment...'),
      );
    }

    if (equipState.blocStatus == EquipmentBlocStatus.error) {
      return Center(
        child: TryAgainPlaceholder(
          message: 'Failed to load equipment.',
          onTryAgain: () {
            context.read<EquipmentBloc>().add(
              const EquipmentBlocEvent.watchEquipment(),
            );
          },
        ),
      );
    }

    if (avatarState.blocStatus == AvatarDetailBlocStatus.error) {
      return Center(
        child: TryAgainPlaceholder(
          message: 'Failed to load avatar stats.',
          onTryAgain: () {
            context.read<AvatarDetailBloc>().add(
              const AvatarDetailBlocEvent.watchAvatar(),
            );
          },
        ),
      );
    }

    return _buildLoadedBody(context, equipState, avatarState);
  }

  Widget _buildLoadedBody(
    BuildContext context,
    EquipmentBlocState equipState,
    AvatarDetailBlocState avatarState,
  ) {
    final user = avatarState.user;

    return SingleChildScrollView(
      clipBehavior: Clip.none,
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.md),
          PaperDollLayout(
            equippedItems: equipState.loadout,
            centerWidget: BlocBuilder<AuthBloc, AuthBlocState>(
              builder: (context, authState) {
                return Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      BlocBuilder<ProfileBloc, ProfileBlocState>(
                        builder: (context, profileState) {
                          return Stack(
                            children: [
                              AppUserAvatar(
                                user: authState.currentUser,

                                avatarSize: 150,
                                customRadius: 10,
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: AppContainer(
                                  onTap: profileState.isUploadingImage
                                      ? null
                                      : () => _onProfilePictureTap(context),
                                  margin: const EdgeInsets.all(AppSpacing.xs),
                                  backgroundColor:
                                      AppColorType.secondaryTransparent,
                                  padding: const EdgeInsets.all(AppSpacing.xs),
                                  child: profileState.isUploadingImage
                                      ? const AppLoader(
                                          size: LoaderSize.small,
                                        )
                                      : const AppIcon(
                                          icon: CupertinoIcons.camera_fill,
                                          size: AppSpacing.mdx,
                                          color: AppColorType.secondary,
                                        ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppContainer(
                        width: double.infinity,
                        backgroundColor: AppColorType.containerDark,
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        child: Column(
                          children: [
                            AppText.body(
                              user?.userName ?? 'Unknown Hero',
                              boldText: true,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            AppText.medium(
                              '${user?.avatarClass?.name.capitalize()} Level ${avatarState.level}',
                              colorType: AppColorType.textLight,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            BlocBuilder<UserRankCubit, UserRankState>(
                              builder: (context, rankState) {
                                final rankText = rankState.rank != null
                                    ? '#${rankState.rank}'
                                    : 'Unranked';

                                if (rankState.rank == null) {
                                  return const SizedBox.shrink();
                                }

                                return AppText.medium(
                                  'Rank: $rankText',
                                  colorType: AppColorType.textDark,
                                  textAlign: TextAlign.center,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            onSlotTapped: (slot) => _onSlotTapped(context, equipState, slot),
          ),
          const SizedBox(height: AppSpacing.sm),

          _buildRealLifeStats(context),
          const SizedBox(height: AppSpacing.md),

          Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.body(
                    'Your game system stats',
                    colorType: AppColorType.textPrimary,
                    boldText: true,
                    bigBody: true,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppText.medium(
                    'Game stats determine your performance in battles against monsters and other players. Increase your stats be getting better gear and leveling up.',
                    colorType: AppColorType.textLight,
                  ),

                  const SizedBox(height: AppSpacing.xxs),
                  const Divider(
                    thickness: 0,
                  ),
                ],
              ),
              AppContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (avatarState.user != null) ...[
                      BlocBuilder<UserRankCubit, UserRankState>(
                        builder: (context, rankState) {
                          return AppContainer(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.sm,
                            ),
                            child: UserLevelProgress(
                              userLevel: _buildUserLevel(avatarState),
                              rank: rankState.rank,
                            ),
                          );
                        },
                      ),
                    ],

                    if (user != null && user.avatarClass != null) ...[
                      _buildGameStatCardWithProjection(
                        user,
                        avatarState,
                        equipState,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),

          if (user != null && user.avatarClass != null) ...[
            const SizedBox(height: AppSpacing.lg),
            _buildStatAllocation(context, avatarState, user, equipState),
          ],

          const SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }

  Widget _buildRealLifeStats(BuildContext context) {
    return AppDropdown(
      dropdownTitle: 'Your real life stats',
      bigTitle: true,
      children: [
        BlocBuilder<ProfileBloc, ProfileBlocState>(
          builder: (context, profileState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.medium(
                  'Gain real-life stats by completing your habits and writing journals. Neglected stats will automatically decrease over time.',
                  colorType: AppColorType.textLight,
                ),
                const SizedBox(height: AppSpacing.xs),
                AppText.medium(
                  'High real-life stats significantly boost your game stats, while low real-life stats can debuff them. Stay consistent to keep your edge in battle!',
                  colorType: AppColorType.textDark,
                ),

                const SizedBox(height: AppSpacing.xxs),
                const Divider(
                  thickness: 0,
                ),
                const SizedBox(height: AppSpacing.xl + AppSpacing.sm),
                _buildStatsChart(profileState),
                const SizedBox(height: AppSpacing.lg),

                if (profileState.realLifeStats != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  RealLifeStatExpansionList(
                    realLifeStats: profileState.realLifeStats!,
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildStatAllocation(
    BuildContext context,
    AvatarDetailBlocState state,
    AppUser user,
    EquipmentBlocState equipState,
  ) {
    final pendingTotal =
        state.pendingArmor +
        state.pendingStrength +
        state.pendingIntelligence +
        state.pendingSpeed +
        state.pendingLuck +
        state.pendingVitality;
    final availableSkillPoints =
        AvatarStatsService.calculateAvailableSkillPoints(
          user: user,
          pendingTotal: pendingTotal,
        );
    final hasPendingChanges =
        state.pendingArmor != 0 ||
        state.pendingStrength != 0 ||
        state.pendingIntelligence != 0 ||
        state.pendingSpeed != 0 ||
        state.pendingLuck != 0 ||
        state.pendingVitality != 0;

    return Column(
      children: [
        IdentityAttributeAllocationSection(
          persistedStats: IdentityAttributesContainer(
            armor: user.armor,
            strength: user.strength,
            intelligence: user.intelligence,
            speed: user.speed,
            luck: user.luck,
            vitality: user.vitality,
          ),
          pendingStats: IdentityAttributesContainer(
            armor: state.pendingArmor,
            strength: state.pendingStrength,
            intelligence: state.pendingIntelligence,
            speed: state.pendingSpeed,
            luck: state.pendingLuck,
            vitality: state.pendingVitality,
          ),
          availableSkillPoints: availableSkillPoints,
          maxStatValue: AvatarStatsService.maxStatValue,
          hasPendingChanges: hasPendingChanges,
          onApplyStats: () {
            context.read<AvatarDetailBloc>().add(
              const AvatarDetailBlocEvent.applyStats(),
            );
          },

          onModifyStat: (statType, delta) {
            context.read<AvatarDetailBloc>().add(
              AvatarDetailBlocEvent.modifyStat(statType, delta),
            );
          },
        ),
      ],
    );
  }

  Map<GameStatKey, int> _buildCombatSheetStats(
    CombatSheet combatSheet, {
    required int effectiveLuck,
  }) {
    return {
      GameStatKey.attackPower: combatSheet.attackPower,
      GameStatKey.magicPower: combatSheet.magicPower,
      GameStatKey.armorPoints: combatSheet.armorRating,
      GameStatKey.magicDefensePoints: combatSheet.magicDefenseRating,
      GameStatKey.maxHp: combatSheet.maxHp,
      GameStatKey.speedPoints: combatSheet.speedRating,
      GameStatKey.luckPoints: effectiveLuck,
    };
  }

  DerivedGameStats _buildDerivedFromSheet(CombatSheet combatSheet) {
    return DerivedGameStats(
      critChance: combatSheet.critChance,
      dodgeChance: combatSheet.dodgeChance,
      physicalDamageReduction: combatSheet.physicalDamageReduction,
      magicDamageReduction: combatSheet.magicDamageReduction,
    );
  }

  CombatSheet _deriveCombatSheet({
    required BattleCombatStats identityAttributes,
    required UnitBaseline baseline,
  }) {
    return getIt<CombatSheetService>().derive(
      baseline: baseline,
      identityAttributes: identityAttributes,
    );
  }

  Widget _buildGameStatCardWithProjection(
    AppUser user,
    AvatarDetailBlocState avatarState,
    EquipmentBlocState equipState,
  ) {
    final hasPendingChanges =
        avatarState.pendingArmor != 0 ||
        avatarState.pendingStrength != 0 ||
        avatarState.pendingIntelligence != 0 ||
        avatarState.pendingSpeed != 0 ||
        avatarState.pendingLuck != 0 ||
        avatarState.pendingVitality != 0;

    final baseline = getIt<EquipmentStatsAggregator>().aggregate(
      avatarClass: user.avatarClass!,
      equippedItems: equipState.loadout,
    );

    final currentSheet = _deriveCombatSheet(
      identityAttributes: BattleCombatStats(
        armor: user.armor,
        strength: user.strength,
        intelligence: user.intelligence,
        speed: user.speed,
        luck: user.luck,
        vitality: user.vitality,
      ),
      baseline: baseline,
    );
    final currentEffectiveLuck = user.luck + baseline.luckPoints;
    final currentStats = _buildCombatSheetStats(
      currentSheet,
      effectiveLuck: currentEffectiveLuck,
    );
    final currentDerived = _buildDerivedFromSheet(currentSheet);

    if (!hasPendingChanges) {
      return GameStatCard(
        stats: currentStats,
        showSign: false,
        applyDisplayFactor: false,
        derivedStats: currentDerived,
      );
    }

    final projectedSheet = _deriveCombatSheet(
      identityAttributes: BattleCombatStats(
        armor: user.armor + avatarState.pendingArmor,
        strength: user.strength + avatarState.pendingStrength,
        intelligence: user.intelligence + avatarState.pendingIntelligence,
        speed: user.speed + avatarState.pendingSpeed,
        luck: user.luck + avatarState.pendingLuck,
        vitality: user.vitality + avatarState.pendingVitality,
      ),
      baseline: baseline,
    );
    final projectedEffectiveLuck =
        user.luck + avatarState.pendingLuck + baseline.luckPoints;

    return GameStatCard(
      stats: currentStats,
      showSign: false,
      applyDisplayFactor: false,
      derivedStats: currentDerived,
      projectedStats: _buildCombatSheetStats(
        projectedSheet,
        effectiveLuck: projectedEffectiveLuck,
      ),
      projectedDerivedStats: _buildDerivedFromSheet(projectedSheet),
    );
  }

  UserLevel _buildUserLevel(AvatarDetailBlocState avatarState) {
    final totalExp = avatarState.user!.expAmount;
    final level = avatarState.level;
    return UserLevel(
      level: level,
      totalExp: totalExp,
      currentLevelExp: ExperienceService.calculateExpForLevel(level),
      nextLevelExp: ExperienceService.calculateExpForLevel(level + 1),
    );
  }

  Widget _buildStatsChart(ProfileBlocState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 50,
        vertical: AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.isLoadingRealLifeStats)
            const Center(child: AppLoader())
          else if (state.realLifeStats != null)
            StatsRadarChart(
              strength: state.realLifeStats!.strength.toDouble(),
              intelligence: state.realLifeStats!.intelligence.toDouble(),
              social: state.realLifeStats!.social.toDouble(),
              vitality: state.realLifeStats!.vitality.toDouble(),
              clarity: state.realLifeStats!.clarity.toDouble(),
              charisma: state.realLifeStats!.charisma.toDouble(),
              willpower: state.realLifeStats!.willpower.toDouble(),
            )
          else
            AppText.body(
              'No stats data available',
              colorType: AppColorType.textLight,
            ),
        ],
      ),
    );
  }

  Future<void> _onProfilePictureTap(BuildContext context) async {
    final imagePickerService = getIt<ImagePickerService>();

    final result = await imagePickerService.pickAndProcessImage(
      context,
      cropConfig: CropConfig.profilePicture,
    );

    switch (result) {
      case Failure(:final message):
        if (message != ImagePickerService.canceledErrorCode &&
            context.mounted) {
          const SnackBarService().showSnackBar(
            message: message,
            type: SnackBarType.error,
          );
        }
      case Success(:final value):
        if (context.mounted) {
          context.read<ProfileBloc>().add(
            ProfileBlocEvent.uploadImage(
              imageData: value.imageData,
              contentType: value.contentType,
            ),
          );
        }
    }
  }

  Future<void> _onSlotTapped(
    BuildContext context,
    EquipmentBlocState state,
    EquipmentSlot slot,
  ) async {
    final currentItem = state.loadout
        .where((item) => item.slot == slot)
        .toList();

    final equippedItem = currentItem.isNotEmpty ? currentItem.first : null;

    final slotItemType = slot.toItemType;
    final availableItems =
        state.inventory.where((item) => item.itemType == slotItemType).toList()
          // sort by total stats desc
          ..sort((a, b) {
            final aTotal = a.totalStats.values.fold<int>(
              0,
              (sum, v) => sum + v,
            );
            final bTotal = b.totalStats.values.fold<int>(
              0,
              (sum, v) => sum + v,
            );
            return bTotal.compareTo(aTotal);
          });

    await BottomSheetService.showBottomSheet<void>(
      scrollableContent: true,
      sheetExtend: 0.75,
      child: SlotSelectionSheet(
        slot: slot,
        currentItem: equippedItem,
        availableItems: availableItems,
        inFlightItemIds: state.inFlightItemIds,
        onEquipItem: (itemInstanceId) {
          context.read<EquipmentBloc>().add(
            EquipmentBlocEvent.equipItem(
              slot: slot,
              itemInstanceId: itemInstanceId,
            ),
          );
          Navigator.of(context, rootNavigator: true).pop();
        },
        onUnequipItem: () {
          context.read<EquipmentBloc>().add(
            EquipmentBlocEvent.unequipItem(slot: slot),
          );
          Navigator.of(context, rootNavigator: true).pop();
        },
      ),
    );
  }
}
