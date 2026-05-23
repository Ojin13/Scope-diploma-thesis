import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/arena/domain/services/arena_opponent_holder.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/battle/domain/services/equipment_stats_aggregator.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/widgets/game_stat_card.dart';
import 'package:scope/features/inventory/presentation/widgets/item_detail_sheet.dart';
import 'package:scope/features/inventory/presentation/widgets/paper_doll_layout.dart';
import 'package:scope/features/inventory/presentation/widgets/real_life_stat_expansion_list.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope/features/leaderboard/presentation/pages/user_equipment_page/bloc/user_equipment_bloc.dart';
import 'package:scope/features/profile/domain/models/user_level.dart';
import 'package:scope/features/profile/presentation/widgets/app_circle_avatar.dart';
import 'package:scope/features/profile/presentation/widgets/stats_radar_chart.dart';
import 'package:scope/features/profile/presentation/widgets/user_level_progress.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/services/experience_service.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class UserEquipmentPage extends StatelessWidget {
  const UserEquipmentPage({required this.userId, super.key});

  final String userId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<UserEquipmentBloc>()
            ..add(UserEquipmentBlocEvent.loadUserEquipment(userId)),
      child: BlocBuilder<UserEquipmentBloc, UserEquipmentBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: state.profile?.userName ?? 'Player Profile',
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, UserEquipmentBlocState state) {
    if (state.blocStatus == UserEquipmentBlocStatus.initial ||
        state.blocStatus == UserEquipmentBlocStatus.loading) {
      return const Center(
        child: AppLoader(loadingMessage: 'Loading player profile...'),
      );
    }

    if (state.blocStatus == UserEquipmentBlocStatus.error ||
        state.profile == null) {
      return Center(
        child: TryAgainPlaceholder(
          message: 'Failed to load player profile.',
          onTryAgain: () {
            context.read<UserEquipmentBloc>().add(
              UserEquipmentBlocEvent.loadUserEquipment(userId),
            );
          },
        ),
      );
    }

    return _buildLoadedBody(context, state.profile!);
  }

  Widget _buildLoadedBody(BuildContext context, UserEquipmentProfile profile) {
    final level = ExperienceService.calculateLevelFromExperience(
      profile.expAmount,
    );

    return SingleChildScrollView(
      clipBehavior: Clip.none,
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.md),
          PaperDollLayout(
            equippedItems: profile.equippedItems,
            onSlotTapped: (slot) => _onSlotTapped(context, profile, slot),
            centerWidget: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppUserAvatar(
                    user: _toAppUser(profile),
                    avatarSize: 150,
                    customRadius: 10,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppContainer(
                    width: double.infinity,
                    backgroundColor: AppColorType.containerDark,
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Column(
                      children: [
                        AppText.body(
                          profile.userName.isNotEmpty
                              ? profile.userName
                              : 'Unknown Hero',
                          boldText: true,
                          textAlign: TextAlign.center,
                        ),
                        if (profile.avatarClass != null) ...[
                          const SizedBox(height: AppSpacing.xxs),
                          AppText.medium(
                            '${profile.avatarClass!.name.capitalize()} Level $level',
                            colorType: AppColorType.textLight,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          AppContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppContainer(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.sm,
                  ),
                  child: UserLevelProgress(
                    userLevel: _buildUserLevel(profile, level),
                  ),
                ),

                if (profile.avatarClass != null) _buildGameStatCard(profile),
              ],
            ),
          ),

          if (profile.avatarClass != null) ...[
            const SizedBox(height: AppSpacing.lg),
            _buildIdentityAttributes(profile),
          ],
          const SizedBox(height: AppSpacing.mdx),

          _buildRealLifeStats(profile),

          if (_canChallenge(context, profile)) ...[
            const SizedBox(height: AppSpacing.lg),
            AppButton.largePrimary(
              text: 'Challenge to Arena',
              onPressed: () => _startPvpBattle(context, profile),
              fullWidth: true,
            ),
          ],
          const SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }

  Widget _buildGameStatCard(UserEquipmentProfile profile) {
    final baseline = getIt<EquipmentStatsAggregator>().aggregate(
      avatarClass: profile.avatarClass!,
      equippedItems: profile.equippedItems,
    );

    final combatSheet = getIt<CombatSheetService>().derive(
      baseline: baseline,
      identityAttributes: BattleCombatStats(
        armor: profile.armor,
        strength: profile.strength,
        intelligence: profile.intelligence,
        speed: profile.speed,
        luck: profile.luck,
        vitality: profile.vitality,
      ),
    );

    final effectiveLuck = profile.luck + baseline.luckPoints;

    return GameStatCard(
      stats: {
        GameStatKey.attackPower: combatSheet.attackPower,
        GameStatKey.magicPower: combatSheet.magicPower,
        GameStatKey.armorPoints: combatSheet.armorRating,
        GameStatKey.magicDefensePoints: combatSheet.magicDefenseRating,
        GameStatKey.maxHp: combatSheet.maxHp,
        GameStatKey.speedPoints: combatSheet.speedRating,
        GameStatKey.luckPoints: effectiveLuck,
      },
      showSign: false,
      applyDisplayFactor: false,
      derivedStats: DerivedGameStats(
        critChance: combatSheet.critChance,
        dodgeChance: combatSheet.dodgeChance,
        physicalDamageReduction: combatSheet.physicalDamageReduction,
        magicDamageReduction: combatSheet.magicDamageReduction,
      ),
    );
  }

  Widget _buildIdentityAttributes(UserEquipmentProfile profile) {
    final stats = {
      for (final attr in IdentityAttributes.values)
        attr: _getAttributeValue(profile, attr),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Attributes',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(width: AppSpacing.sm),
        AppText.medium(
          'Attributes determine the base value of your game stats. You can increase your attributes by leveling-up.',
          colorType: AppColorType.textDark,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Column(
            children: [
              for (
                var index = 0;
                index < IdentityAttributes.values.length;
                index++
              ) ...[
                _buildAttributeRow(
                  IdentityAttributes.values[index],
                  stats[IdentityAttributes.values[index]]!,
                ),
                if (index < IdentityAttributes.values.length - 1)
                  const SizedBox(height: AppSpacing.sm),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAttributeRow(IdentityAttributes attribute, int value) {
    return Row(
      children: [
        AppIcon(
          icon: attribute.icon,
          color: AppColorType.textLight,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: AppText.body(attribute.displayName, boldText: true),
        ),
        AppContainer(
          width: 75,
          backgroundColor: AppColorType.inputColor,
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: AppText.body(
            '$value',
            colorType: AppColorType.textLight,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  int _getAttributeValue(
    UserEquipmentProfile profile,
    IdentityAttributes attribute,
  ) {
    return switch (attribute) {
      IdentityAttributes.armor => profile.armor,
      IdentityAttributes.strength => profile.strength,
      IdentityAttributes.intelligence => profile.intelligence,
      IdentityAttributes.speed => profile.speed,
      IdentityAttributes.luck => profile.luck,
      IdentityAttributes.vitality => profile.vitality,
    };
  }

  Widget _buildRealLifeStats(UserEquipmentProfile profile) {
    final realLifeStats = RealLifeStats(
      strength: profile.realLifeStrength,
      intelligence: profile.realLifeIntelligence,
      social: profile.realLifeSocial,
      vitality: profile.realLifeVitality,
      clarity: profile.realLifeClarity,
      charisma: profile.realLifeCharisma,
      willpower: profile.realLifeWillpower,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.body(
          'Real Life Stats',
          boldText: true,
          colorType: AppColorType.textPrimary,
          bigBody: true,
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

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 50,
            vertical: AppSpacing.md,
          ),
          child: StatsRadarChart(
            strength: realLifeStats.strength.toDouble(),
            intelligence: realLifeStats.intelligence.toDouble(),
            social: realLifeStats.social.toDouble(),
            vitality: realLifeStats.vitality.toDouble(),
            clarity: realLifeStats.clarity.toDouble(),
            charisma: realLifeStats.charisma.toDouble(),
            willpower: realLifeStats.willpower.toDouble(),
          ),
        ),
        const SizedBox(height: AppSpacing.lg + AppSpacing.md),
        RealLifeStatExpansionList(realLifeStats: realLifeStats),
      ],
    );
  }

  UserLevel _buildUserLevel(UserEquipmentProfile profile, int level) {
    return UserLevel(
      level: level,
      totalExp: profile.expAmount,
      currentLevelExp: ExperienceService.calculateExpForLevel(level),
      nextLevelExp: ExperienceService.calculateExpForLevel(level + 1),
    );
  }

  Future<void> _onSlotTapped(
    BuildContext context,
    UserEquipmentProfile profile,
    EquipmentSlot slot,
  ) async {
    final equippedItem = profile.equippedItems
        .where((item) => item.slot == slot)
        .toList();

    if (equippedItem.isEmpty) {
      return;
    }

    final item = equippedItem.first.itemInstance;

    await BottomSheetService.showBottomSheet<void>(
      sheetExtend: 0.75,
      scrollableContent: true,
      child: ItemDetailSheet(
        mode: ItemDetailSheetMode.inventory,
        name: item.name,
        description: item.description,
        imagePath: item.imagePath,
        imageUrl: item.imageUrl,
        itemTypeLabel: item.itemType.displayName,
        itemLevel: item.itemLevel,
        totalStats: item.totalStats,
        rarity: item.rarity,
      ),
    );
  }

  bool _canChallenge(BuildContext context, UserEquipmentProfile profile) {
    if (profile.avatarClass == null) {
      return false;
    }

    final currentUser = context.read<AuthBloc>().state.currentUser;
    if (currentUser == null || currentUser.avatarClass == null) {
      return false;
    }

    return currentUser.id != profile.id;
  }

  void _startPvpBattle(BuildContext context, UserEquipmentProfile profile) {
    getIt<ArenaOpponentHolder>().opponent = profile;
    const PvpBattleRoute().push<void>(context);
  }

  AppUser _toAppUser(UserEquipmentProfile profile) {
    return AppUser(
      id: profile.id,
      userName: profile.userName,
      isAnonymous: false,
      email: '',
      isDeleted: false,
      goldAmount: 0,
      expAmount: profile.expAmount,
      avatarClass: profile.avatarClass,
      profilePictureFilename: profile.profilePictureFilename,
    );
  }
}
