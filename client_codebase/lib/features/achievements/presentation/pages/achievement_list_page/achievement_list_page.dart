import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/achievements/domain/utils/achievement_group_filter.dart';
import 'package:scope/features/achievements/presentation/global_bloc/achievement_bloc.dart';
import 'package:scope/features/achievements/presentation/widgets/achievement_card.dart';
import 'package:scope_core/layers/data/local/tables/achievements/achievement_category.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class AchievementListPage extends StatefulWidget {
  const AchievementListPage({super.key});

  @override
  State<AchievementListPage> createState() => _AchievementListPageState();
}

class _AchievementListPageState extends State<AchievementListPage> {
  String _searchQuery = '';
  bool _showUnlockedOnly = false;

  @override
  void initState() {
    super.initState();
    context.read<AchievementBloc>().add(
      const AchievementBlocEvent.fetchUnlockPercentages(),
    );
  }

  List<AchievementDefinition> _applyFilters(
    List<AchievementDefinition> definitions,
  ) {
    var filtered = definitions;

    if (_showUnlockedOnly) {
      filtered = filtered.where((d) => d.isUnlocked).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (d) =>
                d.isRevealed &&
                (d.name.toLowerCase().contains(query) ||
                    d.description.toLowerCase().contains(query)),
          )
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Achievements',
      body: BlocBuilder<AchievementBloc, AchievementBlocState>(
        builder: (context, state) {
          if (state.status == AchievementBlocStatus.loading) {
            return const Center(child: AppLoader());
          }

          if (state.definitions.isEmpty) {
            return Center(
              child: AppText.body(
                'No achievements yet',
                colorType: AppColorType.textLight,
              ),
            );
          }

          return _buildContent(state);
        },
      ),
    );
  }

  Widget _buildContent(AchievementBlocState state) {
    final filteredDefinitions = _applyFilters(state.definitions);
    final unlockedCount = state.definitions.where((d) => d.isUnlocked).length;
    final totalCount = state.definitions.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(
        top: AppSpacing.smx,
        bottom: AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppProgressBar(
            value: unlockedCount.toDouble(),
            maxValue: totalCount.toDouble(),
            label: 'Progress',
            labelAbove: true,
            trailingValue: true,
            height: 15,
            trailingValueAsPercentage: true,
            showProgressDividers: false,
            foregroundColor: AppColorType.ternaryDeep,
            backgroundColor: AppColorType.black,
            customLabel: Row(
              children: [
                const AppIcon(
                  icon: Icons.emoji_events_rounded,
                  size: 15,
                  color: AppColorType.textDark,
                ),
                const SizedBox(width: AppSpacing.xs),
                AppText.small(
                  'Achievements unlocked ($unlockedCount/$totalCount)',
                  boldText: true,
                  colorType: AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.medium(
            'Your achievements are categorized based on their type. Tap on an achievement to view more details and see how to unlock it. Some achievements are hidden until you unlock them, so keep exploring and completing tasks to discover all the rewards waiting for you!',
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.lg),
          _buildSearchBar(),
          const SizedBox(height: AppSpacing.sm),
          _buildFilterChips(),
          const SizedBox(height: AppSpacing.sm),
          const Divider(height: 0),
          const SizedBox(height: AppSpacing.lg),
          _buildCategorizedList(
            state,
            filteredDefinitions: filteredDefinitions,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return AppTextField(
      showSearchIcon: true,
      labelText: 'Search achievements',
      customFillColorType: AppColorType.inputColor,
      showConstantBorder: true,
      constantBorderColor: AppColorType.containerDecoration,
      onChanged: (value) {
        setState(() {
          _searchQuery = value;
        });
      },
    );
  }

  Widget _buildFilterChips() {
    return Row(
      children: [
        AppContainer(
          onTap: () {
            setState(() {
              _showUnlockedOnly = !_showUnlockedOnly;
            });
          },
          backgroundColor: _showUnlockedOnly
              ? AppColorType.primaryTransparent
              : AppColorType.containerDark,
          showBorder: true,
          borderColor: _showUnlockedOnly
              ? AppColorType.primary
              : AppColorType.containerDecoration,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                icon: Icons.emoji_events_rounded,
                size: 16,
                color: _showUnlockedOnly
                    ? AppColorType.primary
                    : AppColorType.textLight,
              ),
              const SizedBox(width: AppSpacing.xs),
              AppText.medium(
                'Completed only',
                colorType: _showUnlockedOnly
                    ? AppColorType.textPrimary
                    : AppColorType.textLight,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategorizedList(
    AchievementBlocState state, {
    required List<AchievementDefinition> filteredDefinitions,
  }) {
    final hasActiveFilters = _searchQuery.isNotEmpty || _showUnlockedOnly;

    if (hasActiveFilters && filteredDefinitions.isEmpty) {
      return _buildNoResults();
    }

    final grouped = groupBy(
      filteredDefinitions,
      (AchievementDefinition d) => d.category,
    );

    final sortedCategories = grouped.keys.toList()
      ..sort((a, b) => a.index.compareTo(b.index));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < sortedCategories.length; i++) ...[
          _buildSectionTitle(
            _categoryDisplayName(sortedCategories[i]),
            _categoryIcon(sortedCategories[i]),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppContainerDivided(
            items: filterGroupedAchievements(grouped[sortedCategories[i]]!)
                .map(
                  (definition) => AchievementCard(
                    definition: definition,
                    unlockPercentage: state.unlockPercentages[definition.id],
                    onTap: () => AchievementDetailRoute(
                      definitionId: definition.id,
                    ).push<void>(context),
                  ),
                )
                .toList(),
          ),
          if (i < sortedCategories.length - 1)
            const SizedBox(height: AppSpacing.lg),
        ],
      ],
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(
            icon: Icons.search_off_rounded,
            size: 64,
            color: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.md),
          AppText.body(
            _searchQuery.isNotEmpty
                ? 'No achievements found for "$_searchQuery".'
                : 'No completed achievements yet.',
            colorType: AppColorType.textLight,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          AppIcon(
            icon: icon,
            color: AppColorType.primary,
            size: AppSpacing.mdx,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppText.body(
            title,
            boldText: true,
            bigBody: true,
            colorType: AppColorType.textPrimary,
          ),
        ],
      ),
    );
  }

  String _categoryDisplayName(AchievementCategory category) {
    return switch (category) {
      AchievementCategory.stats => 'Stats',
      AchievementCategory.tasks => 'Tasks',
      AchievementCategory.habits => 'Habits',
      AchievementCategory.goals => 'Goals',
      AchievementCategory.battle => 'Battle',
      AchievementCategory.arena => 'Arena',
      AchievementCategory.dungeons => 'Dungeons',
      AchievementCategory.quests => 'Quests',
      AchievementCategory.journal => 'Journal',
      AchievementCategory.soldiers => 'Companions',
      AchievementCategory.misc => 'Other',
    };
  }

  IconData _categoryIcon(AchievementCategory category) {
    return switch (category) {
      AchievementCategory.stats => Icons.bar_chart_rounded,
      AchievementCategory.tasks => Icons.task_alt_rounded,
      AchievementCategory.habits => Icons.repeat_rounded,
      AchievementCategory.goals => Icons.flag_rounded,
      AchievementCategory.battle => Icons.local_fire_department_rounded,
      AchievementCategory.arena => Icons.stadium_rounded,
      AchievementCategory.dungeons => Icons.castle_rounded,
      AchievementCategory.quests => Icons.explore_rounded,
      AchievementCategory.journal => Icons.menu_book_rounded,
      AchievementCategory.soldiers => Icons.shield_rounded,
      AchievementCategory.misc => Icons.auto_awesome_rounded,
    };
  }
}
