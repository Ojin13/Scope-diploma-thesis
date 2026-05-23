import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/premade_habit_search_enums.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/pages/premade_habit_list/bloc/premade_habit_list_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/create_custom_habit_card.dart';
import 'package:scope/features/habits/presentation/widgets/premade_habit_card.dart';
import 'package:scope/features/habits/presentation/widgets/premade_habit_filter_chips.dart';
import 'package:scope/features/habits/presentation/widgets/premade_habit_sort_by.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class PremadeHabitListPage extends StatelessWidget {
  const PremadeHabitListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (blocContext) =>
          getIt<PremadeHabitListBloc>()
            ..add(const PremadeHabitListBlocEvent.watchPremadeHabits()),
      child: BlocBuilder<PremadeHabitListBloc, PremadeHabitListBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: 'New Habit',
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: AppButton.text(
                  text: 'Market',
                  iconOnRight: true,
                  iconPadding: const EdgeInsetsGeometry.only(
                    left: AppSpacing.xs,
                  ),
                  icon: Icons.public_rounded,
                  onPressed: () {
                    const CustomPremadeHabitListRoute().push<void>(context);
                  },
                ),
              ),
            ],
            body: _buildPageBlocStateTree(state, context),
          );
        },
      ),
    );
  }

  Widget _buildPageBlocStateTree(
    PremadeHabitListBlocState state,
    BuildContext context,
  ) {
    switch (state.blocStatus) {
      case PremadeHabitListBlocStatus.loading:
        return _buildLoadingBody();
      case PremadeHabitListBlocStatus.error:
        return _buildErrorBody(context);
      case PremadeHabitListBlocStatus.loaded:
        return _buildPremadeHabitListPage(state, context);
    }
  }

  Widget _buildPremadeHabitListPage(
    PremadeHabitListBlocState state,
    BuildContext context,
  ) {
    // Show custom habit card only when no filters are applied
    final showCustomHabitCard = state.searchQuery.isEmpty;

    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        _buildSearchField(context),
        const SizedBox(height: AppSpacing.sm),
        _buildFilterControls(state, context),
        const SizedBox(height: AppSpacing.sm),
        if (state.filteredHabits.isEmpty) ...[
          _buildNoResultsFound(state),
        ] else ...[
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
                childAspectRatio: 0.7,
              ),
              itemCount:
                  state.filteredHabits.length + (showCustomHabitCard ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == 0 && showCustomHabitCard) {
                  return const CreateCustomHabitCard();
                }

                final premadeHabit =
                    state.filteredHabits[index - (showCustomHabitCard ? 1 : 0)];
                return PremadeHabitCard(
                  premadeHabit: premadeHabit,
                  userAlreadyHasHabit:
                      state.existingHabitsMap[premadeHabit.id] != null,
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildFilterControls(
    PremadeHabitListBlocState state,
    BuildContext context,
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
      dropdownTitle: 'Filters and sorting',
      titleColor: AppColorType.textLight,
      children: [
        PremadeHabitFilterChips(
          selectedTypeFilter: state.habitTypeFilter,
          onTypeFilterSelected: (typeFilter) {
            context.read<PremadeHabitListBloc>().add(
              PremadeHabitListBlocEvent.updateHabitTypeFilter(typeFilter),
            );
          },
          selectedCategory: state.selectedCategory,
          onCategorySelected: (category) {
            context.read<PremadeHabitListBloc>().add(
              PremadeHabitListBlocEvent.updateCategoryFilter(category),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        PremadeHabitSortBy(
          sortField: state.sortField,
          onSortFieldChanged: (field) {
            context.read<PremadeHabitListBloc>().add(
              PremadeHabitListBlocEvent.changeSortField(field),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        const Divider(height: 0),
      ],
    );
  }

  int _countActiveFilters(PremadeHabitListBlocState state) {
    var count = 0;
    if (state.habitTypeFilter != PremadeHabitTypeFilter.all) {
      count++;
    }
    if (state.selectedCategory != null) {
      count++;
    }
    return count;
  }

  Widget _buildNoResultsFound(PremadeHabitListBlocState state) {
    String message;
    final categoryName = state.selectedCategory?.displayName ?? '';

    final hasFilter =
        state.selectedCategory != null ||
        state.habitTypeFilter != PremadeHabitTypeFilter.all;

    if (state.searchQuery.isEmpty && !hasFilter) {
      message = 'No premade habits available.';
    } else if (state.searchQuery.isNotEmpty && hasFilter) {
      message = 'No results found for "${state.searchQuery}" in $categoryName.';
    } else if (state.searchQuery.isNotEmpty) {
      message = 'No results found for "${state.searchQuery}".';
    } else {
      message = 'No habits found in $categoryName.';
    }

    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIcon(
              icon: Icons.search_rounded,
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
      labelText: 'Search premade habits',
      customFillColorType: AppColorType.inputColor,
      showConstantBorder: true,
      constantBorderColor: AppColorType.containerDecoration,
      onChanged: (value) {
        context.read<PremadeHabitListBloc>().add(
          PremadeHabitListBlocEvent.updateSearchQuery(value),
        );
      },
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return Center(
      child: TryAgainPlaceholder(
        message: 'Error loading premade habits',
        onTryAgain: () {
          context.read<PremadeHabitListBloc>().add(
            const PremadeHabitListBlocEvent.watchPremadeHabits(),
          );
        },
      ),
    );
  }

  Widget _buildLoadingBody() {
    return const Center(
      child: AppLoader(loadingMessage: 'Loading premade habits...'),
    );
  }
}
