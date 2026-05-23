import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/premade_habit_search_enums.dart';
import 'package:scope/features/habits/presentation/extensions/habit_category_type_extensions.dart';
import 'package:scope/features/habits/presentation/pages/custom_premade_habit_list/bloc/custom_premade_habit_list_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/custom_premade_habit_card.dart';
import 'package:scope/features/habits/presentation/widgets/premade_habit_filter_chips.dart';
import 'package:scope/features/habits/presentation/widgets/premade_habit_sort_by.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class CustomPremadeHabitListPage extends StatelessWidget {
  const CustomPremadeHabitListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (blocContext) => getIt<CustomPremadeHabitListBloc>()
        ..add(const CustomPremadeHabitListBlocEvent.loadCustomPremadeHabits()),
      child:
          BlocBuilder<
            CustomPremadeHabitListBloc,
            CustomPremadeHabitListBlocState
          >(
            builder: (context, state) {
              return PageRoot(
                title: 'Public Habits',
                body: _buildPageBlocStateTree(state, context),
              );
            },
          ),
    );
  }

  Widget _buildPageBlocStateTree(
    CustomPremadeHabitListBlocState state,
    BuildContext context,
  ) {
    switch (state.blocStatus) {
      case CustomPremadeHabitListBlocStatus.loading:
        return _buildLoadingBody();
      case CustomPremadeHabitListBlocStatus.error:
        return _buildErrorBody(context);
      case CustomPremadeHabitListBlocStatus.loaded:
        return _buildCustomHabitListPage(state, context);
    }
  }

  Widget _buildCustomHabitListPage(
    CustomPremadeHabitListBlocState state,
    BuildContext context,
  ) {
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
            child: RefreshIndicator(
              onRefresh: () async {
                final bloc = context.read<CustomPremadeHabitListBloc>()
                  ..add(const CustomPremadeHabitListBlocEvent.refresh());
                await bloc.stream.firstWhere(
                  (s) =>
                      s.blocStatus != CustomPremadeHabitListBlocStatus.loading,
                );
              },

              child: ListView.separated(
                itemCount: state.filteredHabits.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final customHabit = state.filteredHabits[index];
                  return CustomPremadeHabitCard(
                    customHabit: customHabit,
                    userAlreadyHasHabit:
                        state.existingHabitsMap[customHabit.id] != null,
                  );
                },
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildFilterControls(
    CustomPremadeHabitListBlocState state,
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
            context.read<CustomPremadeHabitListBloc>().add(
              CustomPremadeHabitListBlocEvent.updateHabitTypeFilter(typeFilter),
            );
          },
          selectedCategory: state.selectedCategory,
          onCategorySelected: (category) {
            context.read<CustomPremadeHabitListBloc>().add(
              CustomPremadeHabitListBlocEvent.updateCategoryFilter(category),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        PremadeHabitSortBy(
          sortField: state.sortField,
          onSortFieldChanged: (field) {
            context.read<CustomPremadeHabitListBloc>().add(
              CustomPremadeHabitListBlocEvent.changeSortField(field),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        const Divider(height: 0),
      ],
    );
  }

  int _countActiveFilters(CustomPremadeHabitListBlocState state) {
    var count = 0;
    if (state.habitTypeFilter != PremadeHabitTypeFilter.all) {
      count++;
    }
    if (state.selectedCategory != null) {
      count++;
    }
    return count;
  }

  Widget _buildNoResultsFound(CustomPremadeHabitListBlocState state) {
    String message;
    if (state.searchQuery.isEmpty && state.selectedCategory == null) {
      message =
          'No community habits available yet.\nBe the first to create one!';
    } else if (state.searchQuery.isNotEmpty && state.selectedCategory != null) {
      message =
          'No results found for "${state.searchQuery}" in ${state.selectedCategory!.displayName}.';
    } else if (state.searchQuery.isNotEmpty) {
      message = 'No results found for "${state.searchQuery}".';
    } else {
      message = 'No habits found in ${state.selectedCategory!.displayName}.';
    }

    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIcon(
              icon: Icons.public_rounded,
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
      labelText: 'Search community habits',
      customFillColorType: AppColorType.inputColor,
      showConstantBorder: true,
      constantBorderColor: AppColorType.containerDecoration,
      onChanged: (value) {
        context.read<CustomPremadeHabitListBloc>().add(
          CustomPremadeHabitListBlocEvent.updateSearchQuery(value),
        );
      },
    );
  }

  Widget _buildErrorBody(BuildContext context) {
    return Center(
      child: TryAgainPlaceholder(
        message: 'Error loading community habits',
        onTryAgain: () {
          context.read<CustomPremadeHabitListBloc>().add(
            const CustomPremadeHabitListBlocEvent.loadCustomPremadeHabits(),
          );
        },
      ),
    );
  }

  Widget _buildLoadingBody() {
    return const Center(
      child: AppLoader(loadingMessage: 'Loading community habits...'),
    );
  }
}
