import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/goals/presentation/pages/premade_goal_list/bloc/premade_goal_list_bloc.dart';
import 'package:scope/features/goals/presentation/widgets/create_custom_goal_card.dart';
import 'package:scope/features/goals/presentation/widgets/premade_goal_card.dart';
import 'package:scope/features/goals/presentation/widgets/premade_goal_filter_chips.dart';
import 'package:scope/features/goals/presentation/widgets/premade_goal_sort_by.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class PremadeGoalListPage extends StatelessWidget {
  const PremadeGoalListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (blocContext) =>
          getIt<PremadeGoalListBloc>()
            ..add(const PremadeGoalListBlocEvent.watchPremadeGoals()),
      child: BlocBuilder<PremadeGoalListBloc, PremadeGoalListBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: 'New Goal',
            body: _buildPageBlocStateTree(state, context),
          );
        },
      ),
    );
  }

  Widget _buildPageBlocStateTree(
    PremadeGoalListBlocState state,
    BuildContext context,
  ) {
    switch (state.blocStatus) {
      case PremadeGoalListBlocStatus.loading:
        return _buildLoadingBody();
      case PremadeGoalListBlocStatus.error:
        return _buildErrorBody(context);
      case PremadeGoalListBlocStatus.loaded:
        return _buildPremadeGoalListBody(state, context);
    }
  }

  Widget _buildPremadeGoalListBody(
    PremadeGoalListBlocState state,
    BuildContext context,
  ) {
    final showCustomGoalCard = state.searchQuery.isEmpty;

    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        _buildSearchField(context),
        const SizedBox(height: AppSpacing.sm),
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFilterControls(context, state),
                  ],
                ),
              ),
              _buildGoalResultsSliver(context, state, showCustomGoalCard),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterControls(
    BuildContext context,
    PremadeGoalListBlocState state,
  ) {
    final numberOfActiveFilters = _countActiveFilters(state);

    return AppDropdown(
      initiallyExpanded: false,
      leftIcon: Icons.filter_center_focus,
      titleLeading: numberOfActiveFilters > 0
          ? Padding(
              padding: const EdgeInsets.only(left: AppSpacing.sm),
              child: AppText.body(
                '($numberOfActiveFilters)',
                colorType: AppColorType.textDark,
              ),
            )
          : null,
      dropdownTitle: 'Filters and ordering',
      titleColor: AppColorType.textLight,
      children: [
        PremadeGoalFilterChips(
          selectedCategory: state.selectedCategory,
          onCategorySelected: (category) {
            context.read<PremadeGoalListBloc>().add(
              PremadeGoalListBlocEvent.updateCategoryFilter(category),
            );
          },
          selectedDuration: state.selectedDuration,
          onDurationSelected: (duration) {
            context.read<PremadeGoalListBloc>().add(
              PremadeGoalListBlocEvent.updateDurationFilter(duration),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        PremadeGoalSortBy(
          sortField: state.sortField,
          onSortFieldChanged: (field) {
            context.read<PremadeGoalListBloc>().add(
              PremadeGoalListBlocEvent.changeSortField(field),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        const Divider(height: 0),
        const SizedBox(height: AppSpacing.smx),
      ],
    );
  }

  int _countActiveFilters(PremadeGoalListBlocState state) {
    var count = 0;
    if (state.selectedCategory != null) {
      count++;
    }
    if (state.selectedDuration != null) {
      count++;
    }
    return count;
  }

  Widget _buildGoalResultsSliver(
    BuildContext context,
    PremadeGoalListBlocState state,
    bool showCustomGoalCard,
  ) {
    if (state.filteredGoals.isEmpty) {
      if (!showCustomGoalCard) {
        return _buildNoResultsFoundSliver(state);
      }

      return const SliverPadding(
        padding: EdgeInsets.only(top: AppSpacing.smx),
        sliver: SliverToBoxAdapter(
          child: CreateCustomGoalCard(),
        ),
      );
    }

    final offset = showCustomGoalCard ? 1 : 0;

    return SliverPadding(
      padding: const EdgeInsets.only(
        top: AppSpacing.smx,
        bottom: AppSpacing.lg,
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            if (index == 0 && showCustomGoalCard) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Column(
                  children: [
                    const CreateCustomGoalCard(),

                    const SizedBox(height: AppSpacing.md),

                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            endIndent: AppSpacing.md,
                            indent: AppSpacing.md,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                          ),
                          child: AppText.medium(
                            'Or try premade journeys',
                            colorType: AppColorType.textLight,
                          ),
                        ),
                        const Expanded(
                          child: Divider(
                            endIndent: AppSpacing.md,
                            indent: AppSpacing.md,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }

            final goalIndex = index - offset;
            if (goalIndex >= state.filteredGoals.length) {
              return const SizedBox.shrink();
            }

            final premadeGoal = state.filteredGoals[goalIndex];
            final existingGoal = state.existingGoalsMap[premadeGoal.id];
            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    bottom: goalIndex < state.filteredGoals.length - 1
                        ? AppSpacing.md
                        : 0,
                  ),
                  child: PremadeGoalCard(
                    premadeGoal: premadeGoal,
                    userOwnedGoalId: existingGoal?.id,
                  ),
                ),

                // If last item
                if (index == state.filteredGoals.length + offset - 1) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppContainer(
                    backgroundColor: AppColorType.ternaryTransparent,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            AppText.body(
                              'More premade journey coming soon!',
                              boldText: true,
                              colorType: AppColorType.ternary,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        AppText.medium(
                          'We are working hard to create more premade journeys to help you achieve your goals. Stay tuned for updates! This is just a demo...',
                          colorType: AppColorType.textPrimary,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            );
          },
          childCount: state.filteredGoals.length + offset,
        ),
      ),
    );
  }

  Widget _buildNoResultsFoundSliver(PremadeGoalListBlocState state) {
    String message;

    if (state.searchQuery.isEmpty &&
        state.selectedCategory == null &&
        state.selectedDuration == null) {
      message = 'No premade goals available.';
    } else if (state.searchQuery.isNotEmpty) {
      message = 'No results found for "${state.searchQuery}".';
    } else {
      message = 'No goals match the selected filters.';
    }

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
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
              message,
              colorType: AppColorType.textLight,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return AppTextField(
      showSearchIcon: true,
      labelText: 'Search premade goals',
      customFillColorType: AppColorType.inputColor,
      showConstantBorder: true,
      constantBorderColor: AppColorType.containerDecoration,
      onChanged: (value) {
        context.read<PremadeGoalListBloc>().add(
          PremadeGoalListBlocEvent.updateSearchQuery(value),
        );
      },
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return Center(
      child: TryAgainPlaceholder(
        message: 'Error loading premade goals',
        onTryAgain: () {
          context.read<PremadeGoalListBloc>().add(
            const PremadeGoalListBlocEvent.watchPremadeGoals(),
          );
        },
      ),
    );
  }

  Widget _buildLoadingBody() {
    return const Center(
      child: AppLoader(loadingMessage: 'Loading premade goals...'),
    );
  }
}
