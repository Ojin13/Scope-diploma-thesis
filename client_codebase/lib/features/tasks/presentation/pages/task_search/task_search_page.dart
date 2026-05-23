import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/tasks/domain/models/task_search_enums.dart';
import 'package:scope/features/tasks/domain/services/task_filter_service.dart';
import 'package:scope/features/tasks/presentation/pages/task_search/search_bloc/task_search_bloc.dart';
import 'package:scope/features/tasks/presentation/widgets/search/task_filter_chips.dart';
import 'package:scope/features/tasks/presentation/widgets/search/task_sort_by.dart';
import 'package:scope/features/tasks/presentation/widgets/task_tile.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class TaskSearchPage extends StatelessWidget {
  const TaskSearchPage({
    required this.isSelectionMode,
    super.key,
    this.customFilter,
  });

  final bool isSelectionMode;

  // extra predicate, useful for hiding descendants when picking a parent
  final TaskFilterPredicate? customFilter;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final bloc = getIt<TaskSearchBloc>();
        // set filter before starting the stream so the first emit already uses it
        if (customFilter != null) {
          bloc.add(TaskSearchBlocEvent.setCustomFilter(customFilter));
        }
        bloc.add(const TaskSearchBlocEvent.watchTasks());
        return bloc;
      },
      child: BlocBuilder<TaskSearchBloc, TaskSearchBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: isSelectionMode ? 'Select Task' : 'Search Tasks',
            actions: [
              if (isSelectionMode)
                AppIconButton(
                  icon: Icons.done_rounded,
                  iconColor: state.selectedTaskId != null
                      ? AppColorType.primary
                      : AppColorType.containerDecoration,
                  onPressed: state.selectedTaskId != null
                      ? () {
                          context.pop(state.selectedTaskId);
                        }
                      : null,
                ),
            ],
            body: Column(
              children: [
                // Search field - pinned at top
                const SizedBox(height: AppSpacing.sm),
                _buildSearchField(context),
                const SizedBox(height: AppSpacing.sm),

                if (isSelectionMode && state.customFilter != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  _buildFilterWarningBanner(),
                  const SizedBox(height: AppSpacing.sm),
                ],

                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Filter dropdown
                            _buildFilterControls(context, state),
                          ],
                        ),
                      ),
                      // Results list as sliver
                      _buildSearchResultsSliver(context, state),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterWarningBanner() {
    return AppContainer(
      backgroundColor: AppColorType.secondaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.warning_rounded,
                color: AppColorType.secondary,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body(
                'Some tasks are filtered',
                boldText: true,
                colorType: AppColorType.secondary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            'When selecting a parent task, its own subtasks and tasks with shorter time period will be hidden to prevent logical inconsistencies.',
            colorType: AppColorType.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterControls(BuildContext context, TaskSearchBlocState state) {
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
        // Filter chips
        TaskFilterChips(
          selectedPriority: state.priorityFilter,
          onPrioritySelected: (priority) {
            context.read<TaskSearchBloc>().add(
              TaskSearchBlocEvent.updatePriorityFilter(priority),
            );
          },
          selectedCompletion: state.completionFilter,
          onCompletionSelected: (filter) {
            context.read<TaskSearchBloc>().add(
              TaskSearchBlocEvent.updateCompletionFilter(filter),
            );
          },

          selectedTimePeriod: state.timePeriodFilter,
          onTimePeriodSelected: (type) {
            context.read<TaskSearchBloc>().add(
              TaskSearchBlocEvent.updateTimePeriodFilter(type),
            );
          },
          selectedDifficulty: state.difficultyFilter,
          onDifficultySelected: (difficulty) {
            context.read<TaskSearchBloc>().add(
              TaskSearchBlocEvent.updateDifficultyFilter(difficulty),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),

        // Sort by
        TaskSortBy(
          sortField: state.sortField,
          onSortFieldChanged: (field) {
            context.read<TaskSearchBloc>().add(
              TaskSearchBlocEvent.changeSortField(field),
            );
          },
        ),

        const SizedBox(height: AppSpacing.md),
        const Divider(height: 0),
        const SizedBox(height: AppSpacing.smx),
      ],
    );
  }

  int _countActiveFilters(TaskSearchBlocState state) {
    var count = 0;

    if (state.priorityFilter != null) {
      count++;
    }

    if (state.completionFilter != TaskCompletionFilter.all) {
      count++;
    }

    if (state.timePeriodFilter != null) {
      count++;
    }

    if (state.difficultyFilter != null) {
      count++;
    }

    return count;
  }

  Widget _buildSearchField(BuildContext context) {
    return AppTextField(
      showSearchIcon: true,
      labelText: 'Search task by name',
      customFillColorType: AppColorType.inputColor,
      showConstantBorder: true,
      constantBorderColor: AppColorType.containerDecoration,
      onChanged: (value) {
        context.read<TaskSearchBloc>().add(
          TaskSearchBlocEvent.updateSearchQuery(value),
        );
      },
    );
  }

  Widget _buildSearchResultsSliver(
    BuildContext context,
    TaskSearchBlocState state,
  ) {
    switch (state.blocStatus) {
      case TaskSearchBlocStatus.loading:
        return const SliverFillRemaining(
          hasScrollBody: false,
          child: Center(child: AppLoader(loadingMessage: 'Loading tasks...')),
        );

      case TaskSearchBlocStatus.error:
        return SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: TryAgainPlaceholder(
              message: 'Error loading tasks',
              onTryAgain: () {
                context.read<TaskSearchBloc>().add(
                  const TaskSearchBlocEvent.watchTasks(),
                );
              },
            ),
          ),
        );

      case TaskSearchBlocStatus.loaded:
        if (state.filteredTasks.isEmpty) {
          return _buildNoResultsFoundSliver(state, context);
        }

        return SliverPadding(
          padding: const EdgeInsets.only(top: AppSpacing.smx),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final task = state.filteredTasks[index];
              return AppContainer(
                roundTR: index == 0,
                roundTL: index == 0,
                roundBR: index == state.filteredTasks.length - 1,
                roundBL: index == state.filteredTasks.length - 1,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: state.filteredTasks.length == 1
                        ? AppSpacing.sm
                        : index == state.filteredTasks.length
                        ? 0
                        : AppSpacing.sm,
                    bottom: index == state.filteredTasks.length - 1
                        ? AppSpacing.sm
                        : 0,
                    right: AppSpacing.sm,
                    left: AppSpacing.sm,
                  ),
                  child: TaskTile(
                    task: task,
                    selectionMode: isSelectionMode,
                    isSelected: state.selectedTaskId == task.id,
                    onTap: () {
                      context.read<TaskSearchBloc>().add(
                        TaskSearchBlocEvent.selectTask(task.id),
                      );
                    },
                    showArrow: false,
                    showDeadlineIndicator: true,
                    showTimePeriodIndicator: true,
                  ),
                ),
              );
            }, childCount: state.filteredTasks.length),
          ),
        );
    }
  }

  Widget _buildNoResultsFoundSliver(
    TaskSearchBlocState state,
    BuildContext context,
  ) {
    String message;
    if (state.searchQuery.isEmpty &&
        state.priorityFilter == null &&
        state.completionFilter == TaskCompletionFilter.all) {
      message = 'No tasks available.';
    } else if (state.searchQuery.isNotEmpty) {
      message = 'No results found for "${state.searchQuery}".';
    } else {
      message = 'No tasks match the selected filters.';
    }

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64,
              color: Theme.of(
                context,
              ).extension<AppColors>()?.getColor(AppColorType.textLight),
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
}
