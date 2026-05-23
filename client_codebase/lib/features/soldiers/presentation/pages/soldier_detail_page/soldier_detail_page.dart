import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/app/ui/widgets/identity_attribute_allocation_section.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/services/stat_allocation_projection_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/services/experience_service.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/presentation/widgets/game_stat_card.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/services/soldier_class_service.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/soldier_update_dto.dart';
import 'package:scope/features/soldiers/presentation/pages/soldier_detail_page/bloc/soldier_detail_bloc.dart';
import 'package:scope/features/soldiers/presentation/widgets/demon_hero_image.dart';
import 'package:scope/features/soldiers/presentation/widgets/skill_card.dart';
import 'package:scope/features/soldiers/presentation/widgets/soldier_hero_image.dart';
import 'package:scope_core/extensions/string_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class SoldierDetailPage extends StatefulWidget {
  const SoldierDetailPage({required this.habitId, super.key});

  final String habitId;

  @override
  State<SoldierDetailPage> createState() => _SoldierDetailPageState();
}

class _SoldierDetailPageState extends State<SoldierDetailPage> {
  late final FormGroup _form;
  bool _isFormInitialized = false;
  Timer? _debounceTimer;

  static const String _nameFieldKey = 'name_field';

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _nameFieldKey: FormControl<String>(
        value: '',
        validators: [Validators.required, Validators.maxLength(50)],
      ),
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _form.dispose();
    super.dispose();
  }

  void _initializeFormValues(Soldier soldier) {
    if (!_isFormInitialized) {
      _form.control(_nameFieldKey).value = soldier.name;
      _isFormInitialized = true;
    }
  }

  void _onFieldChanged(BuildContext context) {
    if (!_form.valid || !_isFormInitialized) return;

    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 800), () {
      final bloc = context.read<SoldierDetailBloc>();
      final soldier = bloc.state.soldier;
      if (soldier == null) return;

      final dto = SoldierUpdateDto(
        soldierId: soldier.id,
        name: _form.control(_nameFieldKey).value as String,
      );

      bloc.add(SoldierDetailBlocEvent.updateSoldier(dto));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<SoldierDetailBloc>()
            ..add(SoldierDetailBlocEvent.watchSoldier(widget.habitId)),
      child: BlocConsumer<SoldierDetailBloc, SoldierDetailBlocState>(
        listener: (context, state) {
          if (state.blocStatus == SoldierDetailBlocStatus.loaded &&
              state.soldier != null) {
            _initializeFormValues(state.soldier!);
          }
        },
        builder: (context, state) {
          final isBadHabit = state.habit?.isBadHabit ?? false;
          return PageRoot(
            title: isBadHabit ? 'Habit Demon' : 'Habit Companion',
            smallAppBarSubTitle: isBadHabit
                ? 'Your inner parasite'
                : 'Watch your habit grow strong',
            smallAppBar: true,
            includePadding: false,
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, SoldierDetailBlocState state) {
    switch (state.blocStatus) {
      case SoldierDetailBlocStatus.loading:
        return const Center(
          child: AppLoader(loadingMessage: 'Loading companion'),
        );
      case SoldierDetailBlocStatus.error:
        return Center(
          child: TryAgainPlaceholder(
            message: 'Failed to load companion',
            onTryAgain: () {
              context.read<SoldierDetailBloc>().add(
                SoldierDetailBlocEvent.watchSoldier(widget.habitId),
              );
            },
          ),
        );
      case SoldierDetailBlocStatus.loaded:
        return _buildSoldierDetail(context, state);
    }
  }

  Widget _buildSoldierDetail(
    BuildContext context,
    SoldierDetailBlocState state,
  ) {
    final soldier = state.soldier!;
    final projection = state.projection;
    final isBadHabit = state.habit?.isBadHabit ?? false;

    if (projection == null) {
      return const Center(child: AppLoader(loadingMessage: 'Loading stats'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSoldierImage(
            soldier,
            isBadHabit: isBadHabit,
            categoryType: state.habit?.categoryType,
          ),

          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.title(
                  soldier.name,
                  fontFamily: AppFontFamily.eightBitDragon,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                AppText.medium(
                  isBadHabit
                      ? '${state.habit!.categoryType.displayName} Demon level ${soldier.level}'
                      : '${soldier.soldierClass.name.capitalize()} level ${soldier.level}',
                  boldText: true,
                  colorType: AppColorType.textLight,
                ),

                const SizedBox(
                  height: AppSpacing.md,
                ),

                _buildExpAndHpBars(
                  state,
                  soldier: soldier,
                  projectedMaxHp: projection.projectedCombatSheet.maxHp,
                ),
                const SizedBox(height: AppSpacing.md),
                _buildEditableFields(
                  context,
                  isBadHabit: isBadHabit,
                ),
                const SizedBox(height: AppSpacing.md),

                if (isBadHabit && state.habit != null) ...[
                  _buildDemonClassSection(state.habit!, soldier),
                  const SizedBox(height: AppSpacing.lg),
                  _buildDemonLoreSection(state.habit!, soldier),
                ],

                if (!isBadHabit) ...[
                  _buildGameStatsSection(state, projection),
                  const SizedBox(height: AppSpacing.lg),
                  _buildStatsAllocationSection(context, state, projection),
                  const SizedBox(height: AppSpacing.lg),
                  _buildClassInfo(soldier),
                  const SizedBox(height: AppSpacing.lg),
                  _buildSkillsSection(soldier),
                  const SizedBox(height: AppSpacing.lg),
                  _buildCompanionLoreSection(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSoldierImage(
    Soldier soldier, {
    required bool isBadHabit,
    HabitCategoryType? categoryType,
  }) {
    if (isBadHabit && categoryType != null) {
      return DemonHeroImage(categoryType: categoryType);
    }

    if (soldier.imagePath.isNotEmpty) {
      return SoldierHeroImage(imagePath: soldier.imagePath);
    }

    return const SizedBox(
      height: 300,
      child: Center(
        child: AppIcon(
          icon: Icons.person_rounded,
          size: 150,
          color: AppColorType.textLight,
        ),
      ),
    );
  }

  Widget _buildExpAndHpBars(
    SoldierDetailBlocState state, {
    required Soldier soldier,
    required int projectedMaxHp,
  }) {
    final habit = state.habit;
    if (habit == null) {
      return const SizedBox.shrink();
    }

    final level = habit.getHabitLevel();
    final totalExp = habit.getTotalExperience();
    final currentLevelExp = ExperienceService.calculateExpForLevel(level);
    final nextLevelExp = ExperienceService.calculateExpForLevel(level + 1);

    return AppContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        children: [
          AppProgressBar(
            value: (totalExp - currentLevelExp).toDouble(),
            maxValue: (nextLevelExp - currentLevelExp).toDouble(),
            height: 10,
            labelAbove: true,
            customLabel: AppText.medium(
              'Level $level',
              colorType: AppColorType.textPrimary,
            ),
            trailingValue: true,
            trailingValueSuffix: ' XP',
            backgroundColor: AppColorType.black,
            foregroundColor: AppColorType.progressYellow,
            numberOfDividers: 4,
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildHpBar(soldier: soldier, projectedMaxHp: projectedMaxHp),
        ],
      ),
    );
  }

  Widget _buildEditableFields(
    BuildContext context, {
    required bool isBadHabit,
  }) {
    return ReactiveForm(
      formGroup: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.medium(
            isBadHabit ? 'Habit Demon Name' : 'Habit Companion Name',
            boldText: true,
            colorType: AppColorType.textLight,
          ),

          const SizedBox(height: AppSpacing.xs),
          AppContainer(
            padding: const EdgeInsets.all(AppSpacing.sm),
            backgroundColor: AppColorType.container,
            child: ReactiveAppTextField(
              formControlName: _nameFieldKey,
              labelText: isBadHabit ? 'Demon Name' : 'Companion Name',
              onChange: (_) => _onFieldChanged(context),
              validationMessages: {
                ValidationMessage.required: (_) => 'Name is required',
                ValidationMessage.maxLength: (_) => 'Max 50 characters',
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHpBar({
    required Soldier soldier,
    required int projectedMaxHp,
  }) {
    // Scale current HP proportionally if max HP changed
    final projectedCurrentHp = projectedMaxHp > 0
        ? (soldier.currentHp * projectedMaxHp / soldier.maxHp).round()
        : soldier.currentHp;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppContainer(
          backgroundColor: AppColorType.container,
          child: AppProgressBar(
            value: projectedCurrentHp.toDouble(),
            maxValue: projectedMaxHp.toDouble(),
            height: AppSpacing.mdx,
            foregroundColor: AppColorType.progressRed,
            trailingValue: true,
            labelAbove: true,
            trailingValueAsPercentage: true,
            numberOfDividers: 0,
            customLabel: AppText.medium(
              '$projectedCurrentHp / $projectedMaxHp HP',
              boldText: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsAllocationSection(
    BuildContext context,
    SoldierDetailBlocState state,
    StatAllocationProjectionResult projection,
  ) {
    final soldier = state.soldier!;
    final pendingTotal =
        state.pendingArmor +
        state.pendingStrength +
        state.pendingIntelligence +
        state.pendingSpeed +
        state.pendingLuck +
        state.pendingVitality;
    final available = SoldierStatsService.calculateAvailableSkillPoints(
      soldier,
      pendingTotal,
    );
    final hasPendingChanges = pendingTotal != 0;

    return IdentityAttributeAllocationSection(
      persistedStats: IdentityAttributesContainer(
        armor: soldier.armor,
        strength: soldier.strength,
        intelligence: soldier.intelligence,
        speed: soldier.speed,
        luck: soldier.luck,
        vitality: soldier.vitality,
      ),
      pendingStats: IdentityAttributesContainer(
        armor: state.pendingArmor,
        strength: state.pendingStrength,
        intelligence: state.pendingIntelligence,
        speed: state.pendingSpeed,
        luck: state.pendingLuck,
        vitality: state.pendingVitality,
      ),
      availableSkillPoints: available,
      maxStatValue: SoldierStatsService.maxStatValue,
      hasPendingChanges: hasPendingChanges,
      onApplyStats: () {
        context.read<SoldierDetailBloc>().add(
          const SoldierDetailBlocEvent.applyStats(),
        );
      },
      onModifyStat: (statType, delta) {
        context.read<SoldierDetailBloc>().add(
          SoldierDetailBlocEvent.modifyStat(statType, delta),
        );
      },
    );
  }

  Widget _buildGameStatsSection(
    SoldierDetailBlocState state,
    StatAllocationProjectionResult projection,
  ) {
    final soldier = state.soldier!;
    final currentSheet = projection.currentCombatSheet;
    final currentStats = _buildCombatSheetStats(
      currentSheet,
      effectiveLuck: soldier.luck,
    );
    final currentDerived = _buildDerivedFromSheet(currentSheet);

    final hasPendingChanges =
        state.pendingArmor != 0 ||
        state.pendingStrength != 0 ||
        state.pendingIntelligence != 0 ||
        state.pendingSpeed != 0 ||
        state.pendingLuck != 0 ||
        state.pendingVitality != 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppSectionHeader(
          title: 'Game Stats',
          icon: Icons.bar_chart_rounded,
        ),
        const SizedBox(height: AppSpacing.sm),
        if (hasPendingChanges)
          GameStatCard(
            stats: currentStats,
            showSign: false,
            applyDisplayFactor: false,
            derivedStats: currentDerived,
            projectedStats: _buildCombatSheetStats(
              projection.projectedCombatSheet,
              effectiveLuck: soldier.luck + state.pendingLuck,
            ),
            projectedDerivedStats: _buildDerivedFromSheet(
              projection.projectedCombatSheet,
            ),
          )
        else
          GameStatCard(
            stats: currentStats,
            showSign: false,
            applyDisplayFactor: false,
            derivedStats: currentDerived,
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

  Widget _buildCompanionLoreSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          'About habit companions',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.smx),
          backgroundColor: AppColorType.container,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.medium(
                'A habit companion is the physical embodiment of your good '
                'habit. Every time you complete it, your companion grows '
                'stronger and gains experience. Keep up the habit to level '
                'them up and unlock their full potential as your ally in '
                'battle.',
                colorType: AppColorType.textLight,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDemonLoreSection(Habit habit, Soldier soldier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          'About habit demons',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.smx),
          backgroundColor: AppColorType.container,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.medium(
                'A habit demon is the physical embodiment of your bad '
                'habit. Every time you give in, it grows stronger. Resist '
                'the urge to feed it and chip away at its health - drive '
                'its HP to 0 to banish it for good.',
                colorType: AppColorType.textLight,
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatLingerDuration(int days) {
    if (days <= 0) {
      return 'The demon has just appeared today.';
    }
    if (days == 1) {
      return 'The demon has lingered over you for 1 day now.';
    }
    if (days < 7) {
      return 'The demon has lingered over you for $days days now.';
    }
    if (days < 30) {
      final weeks = days ~/ 7;
      final unit = weeks == 1 ? 'week' : 'weeks';
      return 'The demon has lingered over you for $weeks $unit now.';
    }
    if (days < 365) {
      final months = days ~/ 30;
      final unit = months == 1 ? 'month' : 'months';
      return 'The demon has lingered over you for $months $unit now.';
    }
    final years = days ~/ 365;
    final unit = years == 1 ? 'year' : 'years';
    return 'The demon has lingered over you for $years $unit now.';
  }

  String _demonPowerDescription({
    required int level,
    required double hpFraction,
  }) {
    if (hpFraction <= 0) {
      return 'Vanquished - its essence has been scattered to the void.';
    }
    if (hpFraction <= 0.2) {
      return 'On the brink of collapse - one more push and it is gone.';
    }
    if (hpFraction <= 0.5) {
      return 'Wounded and weakening - your discipline is paying off.';
    }

    if (level >= 20) {
      return 'A towering, ancient horror - its grip on you runs deep.';
    }
    if (level >= 10) {
      return 'A formidable foe - well-fed and dangerous.';
    }
    if (level >= 5) {
      return 'Growing in strength - do not let it settle in.';
    }
    return 'This is a new demon. Weak for now, but dont let him grow stronger.';
  }

  Widget _buildDemonClassSection(Habit habit, Soldier soldier) {
    final categoryType = habit.categoryType;
    final level = habit.getHabitLevel();
    final daysLingering = MockableDate.localNow()
        .difference(habit.startDate)
        .inDays;
    final hpFraction = soldier.maxHp > 0
        ? soldier.currentHp / soldier.maxHp
        : 0.0;

    final lingerText = _formatLingerDuration(daysLingering);
    final powerText = _demonPowerDescription(
      level: level,
      hpFraction: hpFraction,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.smx),
          backgroundColor: AppColorType.container,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppText.body(
                    '${categoryType.displayName} Demon',
                    boldText: true,
                    fontFamily: AppFontFamily.eightBitDragon,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  AppText.medium(
                    '- Level $level',
                    colorType: AppColorType.textLight,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              AppText.medium(
                categoryType.description,
                colorType: AppColorType.textLight,
              ),

              const Divider(),

              AppText.medium(
                lingerText,
                colorType: AppColorType.textPrimary,
                boldText: true,
              ),

              AppText.medium(powerText, colorType: AppColorType.textDark),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildClassInfo(Soldier soldier) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          'Habit companion class',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.xs),
        AppContainer(
          padding: const EdgeInsets.all(AppSpacing.md),
          backgroundColor: AppColorType.container,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.body(
                SoldierClassService.getName(soldier.soldierClass),
                boldText: true,
                fontFamily: AppFontFamily.eightBitDragon,
              ),
              const SizedBox(height: AppSpacing.xs),
              AppText.medium(
                SoldierClassService.getDescription(soldier.soldierClass),
                colorType: AppColorType.textLight,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsSection(Soldier soldier) {
    final skills = SkillRegistry.byClass[soldier.soldierClass] ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          'Habit companion spells',
          boldText: true,
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.xs),
        for (var i = 0; i < skills.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.sm),
          SkillCard(skill: skills[i]),
        ],
      ],
    );
  }
}
