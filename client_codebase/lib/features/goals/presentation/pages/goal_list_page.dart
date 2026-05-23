import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/checklist/presentation/widgets/checklist_progress_banner.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/widgets/goal_tile.dart';
import 'package:scope/features/wishlist/presentation/widgets/silver_amount.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class GoalListPage extends StatefulWidget {
  const GoalListPage({super.key});

  @override
  State<GoalListPage> createState() => _GoalListPageState();
}

class _GoalListPageState extends State<GoalListPage> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Your Goals',
      includePadding: false,
      actions: [
        const Padding(
          padding: EdgeInsetsGeometry.only(right: AppSpacing.md),
          child: SilverAmount(),
        ),
        AppIconButton(
          iconColor: AppColorType.primary,
          icon: Icons.add,
          onPressed: () {
            const PremadeGoalListRoute().push<void>(context);
          },
        ),
      ],
      body: BlocBuilder<GoalBloc, GoalBlocState>(
        builder: (context, state) {
          return _buildBody(state);
        },
      ),
    );
  }

  Widget _buildBody(GoalBlocState state) {
    return Column(
      children: [
        const ChecklistProgressBanner(),
        if (state.status == GoalBlocStatus.loading)
          _buildCenterWrapper(const AppLoader())
        else if (state.status == GoalBlocStatus.error)
          _buildCenterWrapper(
            TryAgainPlaceholder(
              message: 'Failed to load goals',
              onTryAgain: () {
                context.read<GoalBloc>().add(const GoalBlocEvent.watchGoals());
              },
            ),
          )
        else
          _buildGoalListing(state),
      ],
    );
  }

  Widget _buildCenterWrapper(Widget child) {
    return Expanded(child: Center(child: child));
  }

  Widget _buildGoalListing(GoalBlocState state) {
    final allTopLevel = state.allGoals.topLevel;
    final isSearching = _searchQuery.trim().isNotEmpty;

    if (allTopLevel.isEmpty && !isSearching) {
      return _buildCenterWrapper(_buildEmptyState());
    }

    return Expanded(
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.xs),
          _buildSearchBar(),
          const SizedBox(height: AppSpacing.sm),
          if (isSearching)
            _buildSearchResults(allTopLevel)
          else
            _buildDropdownSections(allTopLevel),
        ],
      ),
    );
  }

  Widget _buildDropdownSections(List<Goal> allTopLevel) {
    final customGoals = allTopLevel
        .where((g) => g.premadeGoalId == null)
        .toList();
    final premadeGoals = allTopLevel
        .where((g) => g.premadeGoalId != null)
        .toList();

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: ListView(
          padding: const EdgeInsets.only(
            bottom: AppSpacing.xxl * 2,
          ),
          children: [
            if (premadeGoals.isNotEmpty)
              _buildGoalDropdown(
                title: 'Journeys',
                goals: premadeGoals,
              ),
            if (customGoals.isNotEmpty && premadeGoals.isNotEmpty)
              const SizedBox(height: AppSpacing.sm),
            if (customGoals.isNotEmpty)
              _buildGoalDropdown(title: 'Custom goals', goals: customGoals),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalDropdown({
    required String title,
    required List<Goal> goals,
  }) {
    final activeGoals = goals.where((g) => !g.isCompleted).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final completedGoals = goals.where((g) => g.isCompleted).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return AppDropdown(
      titleColor: AppColorType.textLight,
      dropdownTitle: title,
      children: [
        ...activeGoals.map(_buildGoalTile),
        ...completedGoals.map(
          (goal) => Opacity(opacity: 0.4, child: _buildGoalTile(goal)),
        ),
      ],
    );
  }

  Widget _buildSearchResults(List<Goal> allTopLevel) {
    final query = _searchQuery.trim().toLowerCase();
    final results =
        allTopLevel.where((g) => g.name.toLowerCase().contains(query)).toList()
          ..sort((a, b) {
            if (a.isCompleted != b.isCompleted) {
              return a.isCompleted ? 1 : -1;
            }
            return b.createdAt.compareTo(a.createdAt);
          });

    if (results.isEmpty) {
      return _buildCenterWrapper(_buildNoResults());
    }

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.md,
              right: AppSpacing.md,
              top: AppSpacing.sm,
            ),
            child: AppText.medium(
              'Found ${results.length} result${results.length == 1 ? '' : 's'}:',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final goal = results[index];
                final tile = _buildGoalTile(goal);
                return goal.isCompleted
                    ? Opacity(opacity: 0.5, child: tile)
                    : tile;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: AppTextField(
        showSearchIcon: true,
        labelText: 'Search your goals',
        customFillColorType: AppColorType.inputColor,
        showConstantBorder: true,
        constantBorderColor: AppColorType.containerDecoration,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
      ),
    );
  }

  Widget _buildGoalTile(Goal goal) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: GoalTile(goal: goal),
    );
  }

  Widget _buildNoResults() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppIcon(
          icon: Icons.search_off_rounded,
          size: 64,
          color: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.md),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: AppText.body(
            'No goals match "$_searchQuery".',
            colorType: AppColorType.textLight,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppIcon(
          icon: Icons.flag_outlined,
          size: 64,
          color: AppColorType.primaryDark,
        ),
        const SizedBox(height: AppSpacing.md),
        AppText.body(
          'No goals yet.\nLets plan out your future.',
          colorType: AppColorType.textLight,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton.largePrimary(
          text: 'Setup your first goal',
          onPressed: () {
            const PremadeGoalListRoute().push<void>(context);
          },
        ),
      ],
    );
  }
}
