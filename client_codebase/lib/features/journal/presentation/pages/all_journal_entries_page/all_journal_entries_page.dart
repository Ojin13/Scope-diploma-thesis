import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/models/journal_search_enums.dart';
import 'package:scope/features/journal/presentation/pages/all_journal_entries_page/bloc/all_journal_entries_bloc.dart';
import 'package:scope/features/journal/presentation/widgets/journal_entry_card.dart';
import 'package:scope/features/journal/presentation/widgets/journal_filter_chips.dart';
import 'package:scope/features/journal/presentation/widgets/journal_sort_by.dart';
import 'package:scope/features/journal/presentation/widgets/journal_type_selector_sheet.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class AllJournalEntriesPage extends StatelessWidget {
  const AllJournalEntriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AllJournalEntriesBloc>(),
      child: BlocBuilder<AllJournalEntriesBloc, AllJournalEntriesBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: 'Adventure Journal',
            smallAppBar: true,
            actions: [
              AppIconButton(
                icon: Icons.add,
                iconColor: AppColorType.primary,
                onPressed: () {
                  BottomSheetService.showBottomSheet<void>(
                    child: JournalTypeSelectorSheet(
                      questionSets: state.globalQuestionSets,
                    ),
                    scrollableContent: true,
                    sheetExtend: 0.75,
                  );
                },
              ),
            ],
            body: _buildBody(state, context),
          );
        },
      ),
    );
  }

  Widget _buildBody(AllJournalEntriesBlocState state, BuildContext context) {
    switch (state.blocStatus) {
      case AllJournalEntriesBlocStatus.loading:
        return const Center(
          child: AppLoader(loadingMessage: 'Loading journal entries'),
        );
      case AllJournalEntriesBlocStatus.error:
        return Center(
          child: TryAgainPlaceholder(
            message: 'Error loading journal entries',
            onTryAgain: () {
              context.read<AllJournalEntriesBloc>().add(
                const AllJournalEntriesBlocEvent.watchEntries(),
              );
            },
          ),
        );
      case AllJournalEntriesBlocStatus.loaded:
        return _buildLoadedContent(state, context);
    }
  }

  Widget _buildLoadedContent(
    AllJournalEntriesBlocState state,
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.sm),
        AppText.medium(
          'Every good adventurer keeps a journal to reflect on their life journey. It is time to write yours.',
          colorType: AppColorType.textLight,
          textAlign: TextAlign.left,
          boldText: true,
        ),
        const SizedBox(height: AppSpacing.xxs),
        AppText.medium(
          'Reflect on your life progress with guided or free journaling. Regular daily, weekly or monthly reflection will give you much needed clarity for your journey.',
          colorType: AppColorType.textDark,
          textAlign: TextAlign.left,
        ),
        const SizedBox(height: AppSpacing.md),
        _buildSearchField(context),
        const SizedBox(height: AppSpacing.sm),
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _buildFilterControls(context, state),
              ),
              if (state.entries.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildNoResultsFound(state),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final entry = state.entries[index];
                        return _buildEntryCard(entry, context);
                      },
                      childCount: state.entries.length,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return AppTextField(
      showSearchIcon: true,
      labelText: 'Search journal entries ...',
      customFillColorType: AppColorType.inputColor,
      showConstantBorder: true,
      constantBorderColor: AppColorType.containerDecoration,
      onChanged: (value) {
        context.read<AllJournalEntriesBloc>().add(
          AllJournalEntriesBlocEvent.updateSearchQuery(value),
        );
      },
    );
  }

  Widget _buildFilterControls(
    BuildContext context,
    AllJournalEntriesBlocState state,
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
        JournalFilterChips(
          selectedPeriodType: state.selectedPeriodType,
          onPeriodTypeSelected: (type) {
            context.read<AllJournalEntriesBloc>().add(
              AllJournalEntriesBlocEvent.updatePeriodTypeFilter(type),
            );
          },
          selectedEntryType: state.entryTypeFilter,
          onEntryTypeSelected: (filter) {
            context.read<AllJournalEntriesBloc>().add(
              AllJournalEntriesBlocEvent.updateEntryTypeFilter(filter),
            );
          },
          selectedGoalFilter: state.goalFilter,
          onGoalFilterSelected: (filter) {
            context.read<AllJournalEntriesBloc>().add(
              AllJournalEntriesBlocEvent.updateGoalFilter(filter),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        JournalSortBy(
          sortField: state.sortField,
          onSortFieldChanged: (field) {
            context.read<AllJournalEntriesBloc>().add(
              AllJournalEntriesBlocEvent.changeSortField(field),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        const Divider(height: 0),
        const SizedBox(height: AppSpacing.smx),
      ],
    );
  }

  int _countActiveFilters(AllJournalEntriesBlocState state) {
    var count = 0;
    if (state.selectedPeriodType != null) {
      count++;
    }
    if (state.entryTypeFilter != JournalEntryTypeFilter.all) {
      count++;
    }
    if (state.goalFilter != JournalGoalFilter.all) {
      count++;
    }
    return count;
  }

  Widget _buildEntryCard(
    JournalEntry entry,
    BuildContext context,
  ) {
    return JournalEntryCard(
      key: ValueKey(entry.id),
      entry: entry,
      onTap: () {
        JournalEntryDetailRoute(entryId: entry.id).push<void>(context);
      },
    );
  }

  Widget _buildNoResultsFound(AllJournalEntriesBlocState state) {
    final hasFilters =
        state.searchQuery.isNotEmpty ||
        state.selectedPeriodType != null ||
        state.entryTypeFilter != JournalEntryTypeFilter.all ||
        state.goalFilter != JournalGoalFilter.all;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(
            icon: CupertinoIcons.book_fill,
            size: 64,
            color: AppColorType.primaryDeep,
          ),
          const SizedBox(height: AppSpacing.md),
          AppText.body(
            hasFilters
                ? 'No results found'
                : 'No journal entries yet.\nTime to reflect!',
            colorType: AppColorType.textLight,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
