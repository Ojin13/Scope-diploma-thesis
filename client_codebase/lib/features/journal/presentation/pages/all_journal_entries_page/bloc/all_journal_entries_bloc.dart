import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/models/journal_search_enums.dart';
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart';
import 'package:scope/features/journal/presentation/utils/journal_ai_eligibility.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

part 'all_journal_entries_bloc_event.dart';
part 'all_journal_entries_bloc_state.dart';
part 'all_journal_entries_bloc.freezed.dart';

@injectable
class AllJournalEntriesBloc
    extends Bloc<AllJournalEntriesBlocEvent, AllJournalEntriesBlocState> {
  AllJournalEntriesBloc({
    required JournalEntryFacade facade,
    required SnackBarService snackBarService,
  }) : _facade = facade,
       _snackBarService = snackBarService,
       super(const AllJournalEntriesBlocState()) {
    on<AllJournalEntriesBlocEvent>(_onEvent);
    add(const AllJournalEntriesBlocEvent.watchEntries());
    add(const AllJournalEntriesBlocEvent.watchGlobalQuestionSets());
  }
  final JournalEntryFacade _facade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    AllJournalEntriesBlocEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    await event.map(
      watchEntries: (e) => _onWatchEntries(e, emit),
      watchGlobalQuestionSets: (e) => _onWatchGlobalQuestionSets(e, emit),
      deleteEntry: (e) => _onDeleteEntry(e, emit),
      undoDeletion: (e) => _onUndoDeletion(e, emit),
      analyzeEntryWithAi: (e) => _onAnalyzeEntryWithAi(e, emit),
      updateSearchQuery: (e) => _onUpdateSearchQuery(e, emit),
      updatePeriodTypeFilter: (e) => _onUpdatePeriodTypeFilter(e, emit),
      updateEntryTypeFilter: (e) => _onUpdateEntryTypeFilter(e, emit),
      updateGoalFilter: (e) => _onUpdateGoalFilter(e, emit),
      changeSortField: (e) => _onChangeSortField(e, emit),
    );
  }

  Future<void> _onWatchEntries(
    _WatchEntriesEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final journalEntriesStreamResult = await _facade
        .getAllJournalEntriesUsecase(NoParams());

    final entriesStream = journalEntriesStreamResult.getOrDefault(
      Stream<List<JournalEntry>>.value([]),
    );

    await emit.forEach(
      entriesStream,
      onData: (allJournalEntries) {
        final filteredEntries = _filterAndSortEntries(
          allJournalEntries,
          searchQuery: state.searchQuery,
          periodType: state.selectedPeriodType,
          entryTypeFilter: state.entryTypeFilter,
          goalFilter: state.goalFilter,
          sortField: state.sortField,
        );

        return state.copyWith(
          allEntries: allJournalEntries,
          entries: filteredEntries,
          blocStatus: AllJournalEntriesBlocStatus.loaded,
        );
      },
      onError: (_, _) {
        _snackBarService.showSnackBar(
          message: 'Failed to load journal entries.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const AllJournalEntriesBlocEvent.watchEntries());
          },
        );
        return state.copyWith(blocStatus: AllJournalEntriesBlocStatus.error);
      },
    );
  }

  Future<void> _onWatchGlobalQuestionSets(
    _WatchGlobalQuestionSetsEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final result = _facade.watchGlobalQuestionSetsUsecase();

    final stream = switch (result) {
      Success(:final value) => value,
      Failure() => Stream<List<GuidedJournalQuestionSet>>.value([]),
    };

    await emit.forEach(
      stream,
      onData: (questionSets) =>
          state.copyWith(globalQuestionSets: questionSets),
    );
  }

  Future<void> _onDeleteEntry(
    _DeleteEntryEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final result = await _facade.deleteJournalEntryUsecase(event.entry);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Journal entry deleted successfully.',
          type: SnackBarType.success,
          undoCallback: () {
            if (isClosed) return;
            add(AllJournalEntriesBlocEvent.undoDeletion(event.entry));
          },
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete journal entry.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(AllJournalEntriesBlocEvent.deleteEntry(event.entry));
          },
        );
    }
  }

  Future<void> _onUndoDeletion(
    _UndoDeletionEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final result = await _facade.undoJournalEntryDeletionUsecase(event.entry);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Journal entry restored successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to restore journal entry.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(AllJournalEntriesBlocEvent.undoDeletion(event.entry));
          },
        );
    }
  }

  Future<void> _onUpdateSearchQuery(
    _UpdateSearchQueryEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final processedEntries = _filterAndSortEntries(
      state.allEntries,
      searchQuery: event.query,
      periodType: state.selectedPeriodType,
      entryTypeFilter: state.entryTypeFilter,
      goalFilter: state.goalFilter,

      sortField: state.sortField,
    );
    emit(state.copyWith(searchQuery: event.query, entries: processedEntries));
  }

  Future<void> _onUpdatePeriodTypeFilter(
    _UpdatePeriodTypeFilterEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final processedEntries = _filterAndSortEntries(
      state.allEntries,
      searchQuery: state.searchQuery,
      periodType: event.periodType,
      entryTypeFilter: state.entryTypeFilter,
      goalFilter: state.goalFilter,
      sortField: state.sortField,
    );
    emit(
      state.copyWith(
        selectedPeriodType: event.periodType,
        entries: processedEntries,
      ),
    );
  }

  Future<void> _onUpdateEntryTypeFilter(
    _UpdateEntryTypeFilterEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final processedEntries = _filterAndSortEntries(
      state.allEntries,
      searchQuery: state.searchQuery,
      periodType: state.selectedPeriodType,
      entryTypeFilter: event.filter,
      goalFilter: state.goalFilter,

      sortField: state.sortField,
    );
    emit(
      state.copyWith(
        entryTypeFilter: event.filter,
        entries: processedEntries,
      ),
    );
  }

  Future<void> _onUpdateGoalFilter(
    _UpdateGoalFilterEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final processedEntries = _filterAndSortEntries(
      state.allEntries,
      searchQuery: state.searchQuery,
      periodType: state.selectedPeriodType,
      entryTypeFilter: state.entryTypeFilter,
      goalFilter: event.filter,

      sortField: state.sortField,
    );
    emit(
      state.copyWith(goalFilter: event.filter, entries: processedEntries),
    );
  }

  Future<void> _onChangeSortField(
    _ChangeSortFieldEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    final processedEntries = _filterAndSortEntries(
      state.allEntries,
      searchQuery: state.searchQuery,
      periodType: state.selectedPeriodType,
      entryTypeFilter: state.entryTypeFilter,
      goalFilter: state.goalFilter,

      sortField: event.field,
    );
    emit(
      state.copyWith(sortField: event.field, entries: processedEntries),
    );
  }

  Future<void> _onAnalyzeEntryWithAi(
    _AnalyzeEntryWithAiEvent event,
    Emitter<AllJournalEntriesBlocState> emit,
  ) async {
    if (state.analyzingEntryIds.contains(event.entry.id)) {
      return;
    }

    final latestEntry = state.allEntries.firstWhere(
      (entry) => entry.id == event.entry.id,
      orElse: () => event.entry,
    );
    final canAnalyze = JournalAiEligibility.canAnalyzeEntry(
      latestEntry,
      state.allEntries,
    );
    if (!canAnalyze) {
      _snackBarService.showSnackBar(
        message:
            'AI analysis can be used up to ${JournalAiEligibility.dailyAnalysisLimit} times per day for unguided daily journals.',
        type: SnackBarType.error,
      );
      return;
    }

    emit(
      state.copyWith(
        analyzingEntryIds: [...state.analyzingEntryIds, event.entry.id],
      ),
    );

    final result = await _facade.analyzeJournalEntryStatsUseCase(latestEntry);

    emit(
      state.copyWith(
        analyzingEntryIds: state.analyzingEntryIds
            .where((id) => id != event.entry.id)
            .toList(),
      ),
    );

    switch (result) {
      case Success(:final value):
        _snackBarService.showSnackBar(
          message: value.hasAiStatChanges
              ? 'AI analysis completed. Stats were updated.'
              : 'Analyzed: no relevant stat changes.',
          type: SnackBarType.success,
        );
      case Failure(:final message):
        _snackBarService.showSnackBar(
          message: message,
          type: SnackBarType.error,
        );
    }
  }

  List<JournalEntry> _filterAndSortEntries(
    List<JournalEntry> entries, {
    required String searchQuery,
    required TimePeriodType? periodType,
    required JournalEntryTypeFilter entryTypeFilter,
    required JournalGoalFilter goalFilter,
    required JournalSortField sortField,
  }) {
    var filteredEntries = entries;

    if (periodType != null) {
      filteredEntries = filteredEntries
          .where(
            (entry) => entry.timePeriod.timePeriodType == periodType,
          )
          .toList();
    }

    switch (entryTypeFilter) {
      case JournalEntryTypeFilter.all:
        break;
      case JournalEntryTypeFilter.freeWrite:
        filteredEntries = filteredEntries
            .where(
              (entry) =>
                  entry.guidedJournalQuestionSetId == null &&
                  entry.purpose == JournalEntryPurpose.normalWrite,
            )
            .toList();
      case JournalEntryTypeFilter.guided:
        filteredEntries = filteredEntries
            .where((entry) => entry.guidedJournalQuestionSetId != null)
            .toList();
      case JournalEntryTypeFilter.plan:
        filteredEntries = filteredEntries
            .where((entry) => entry.purpose == JournalEntryPurpose.plan)
            .toList();
      case JournalEntryTypeFilter.retrospection:
        filteredEntries = filteredEntries
            .where(
              (entry) => entry.purpose == JournalEntryPurpose.retrospection,
            )
            .toList();
    }

    switch (goalFilter) {
      case JournalGoalFilter.all:
        break;
      case JournalGoalFilter.linkedToGoal:
        filteredEntries = filteredEntries
            .where((entry) => entry.goalId != null)
            .toList();
      case JournalGoalFilter.notLinked:
        filteredEntries = filteredEntries
            .where((entry) => entry.goalId == null)
            .toList();
    }

    if (searchQuery.isNotEmpty) {
      filteredEntries = filteredEntries.where((entry) {
        final headline = entry.headline.toLowerCase();
        final content = entry.content.toLowerCase();
        final query = searchQuery.toLowerCase();
        return headline.contains(query) || content.contains(query);
      }).toList();
    }

    final sortedEntries = List<JournalEntry>.from(filteredEntries);
    switch (sortField) {
      case JournalSortField.date:
        sortedEntries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case JournalSortField.length:
        sortedEntries.sort(
          (a, b) => b.content.length.compareTo(a.content.length),
        );
      case JournalSortField.name:
        sortedEntries.sort(
          (a, b) => a.headline.toLowerCase().compareTo(
            b.headline.toLowerCase(),
          ),
        );
    }

    return sortedEntries;
  }
}
