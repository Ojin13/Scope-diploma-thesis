import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/services/goal_facade.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_update_dto.dart';
import 'package:scope/features/journal/presentation/utils/journal_ai_eligibility.dart';
import 'package:scope_core/scope_core.dart';

part 'journal_entry_detail_bloc_event.dart';
part 'journal_entry_detail_bloc_state.dart';
part 'journal_entry_detail_bloc.freezed.dart';

@injectable
class JournalEntryDetailBloc
    extends Bloc<JournalEntryDetailBlocEvent, JournalEntryDetailBlocState> {
  JournalEntryDetailBloc({
    required JournalEntryFacade journalFacade,
    required GoalFacade goalFacade,
    required SnackBarService snackBarService,
    @factoryParam required String entryId,
  }) : _journalFacade = journalFacade,
       _goalFacade = goalFacade,
       _snackBarService = snackBarService,
       _entryId = entryId,
       super(const JournalEntryDetailBlocState()) {
    on<JournalEntryDetailBlocEvent>(_onEvent);
    add(JournalEntryDetailBlocEvent.loadEntry(entryId));
    add(const JournalEntryDetailBlocEvent.watchSiblingEntries());
  }

  final JournalEntryFacade _journalFacade;
  final GoalFacade _goalFacade;
  final SnackBarService _snackBarService;
  final String _entryId;

  Future<void> _onEvent(
    JournalEntryDetailBlocEvent event,
    Emitter<JournalEntryDetailBlocState> emit,
  ) async {
    await event.map(
      loadEntry: (e) => _onLoadEntry(e, emit),
      watchSiblingEntries: (e) => _onWatchSiblingEntries(e, emit),
      toggleEditMode: (e) => _onToggleEditMode(e, emit),
      saveEdit: (e) => _onSaveEdit(e, emit),
      analyzeWithAi: (e) => _onAnalyzeWithAi(e, emit),
      deleteEntry: (e) => _onDeleteEntry(e, emit),
    );
  }

  Future<void> _onLoadEntry(
    _LoadEntryEvent event,
    Emitter<JournalEntryDetailBlocState> emit,
  ) async {
    final result = await _journalFacade.getJournalEntryByIdUsecase(
      event.entryId,
    );

    switch (result) {
      case Success(:final value):
        Goal? linkedGoal;
        if (value.goalId != null) {
          final goalResult = await _goalFacade.getGoalByIdUsecase(
            value.goalId!,
          );
          if (goalResult case Success(:final value)) {
            linkedGoal = value;
          }
        }
        emit(
          state.copyWith(
            entry: value,
            linkedGoal: linkedGoal,
            status: JournalEntryDetailStatus.loaded,
          ),
        );
      case Failure():
        emit(state.copyWith(status: JournalEntryDetailStatus.error));
    }
  }

  Future<void> _onWatchSiblingEntries(
    _WatchSiblingEntriesEvent event,
    Emitter<JournalEntryDetailBlocState> emit,
  ) async {
    final streamResult = await _journalFacade.getAllJournalEntriesUsecase(
      NoParams(),
    );

    final stream = streamResult.getOrDefault(
      Stream<List<JournalEntry>>.value([]),
    );

    await emit.forEach(
      stream,
      onData: (entries) {
        // keep the entry reactive too
        final updatedEntry = entries.where((e) => e.id == _entryId).firstOrNull;
        return state.copyWith(
          siblingEntries: entries,
          entry: updatedEntry ?? state.entry,
        );
      },
    );
  }

  Future<void> _onToggleEditMode(
    _ToggleEditModeEvent event,
    Emitter<JournalEntryDetailBlocState> emit,
  ) async {
    emit(state.copyWith(isEditing: !state.isEditing));
  }

  Future<void> _onSaveEdit(
    _SaveEditEvent event,
    Emitter<JournalEntryDetailBlocState> emit,
  ) async {
    if (state.entry == null) return;

    emit(state.copyWith(status: JournalEntryDetailStatus.saving));

    final dto = JournalEntryUpdateDto(
      entry: state.entry!,
      headline: event.headline.trimRight(),
      content: event.content.trimRight(),
    );

    final result = await _journalFacade.updateJournalEntryUsecase(dto);

    switch (result) {
      case Success():
        emit(
          state.copyWith(
            status: JournalEntryDetailStatus.loaded,
            isEditing: false,
          ),
        );
        _snackBarService.showSnackBar(
          message: 'Journal entry updated successfully.',
          type: SnackBarType.success,
        );
        add(JournalEntryDetailBlocEvent.loadEntry(_entryId));
      case Failure():
        emit(state.copyWith(status: JournalEntryDetailStatus.loaded));
        _snackBarService.showSnackBar(
          message: 'Failed to update journal entry. Please try again.',
          type: SnackBarType.error,
        );
    }
  }

  Future<void> _onAnalyzeWithAi(
    _AnalyzeWithAiEvent event,
    Emitter<JournalEntryDetailBlocState> emit,
  ) async {
    if (state.entry == null || state.isAnalyzing) return;

    final entry = state.entry!;
    final canAnalyze = JournalAiEligibility.canAnalyzeEntry(
      entry,
      state.siblingEntries,
    );
    if (!canAnalyze) {
      _snackBarService.showSnackBar(
        message:
            'AI analysis can be used up to ${JournalAiEligibility.dailyAnalysisLimit} times per day for unguided daily journals.',
        type: SnackBarType.error,
      );
      return;
    }

    emit(state.copyWith(isAnalyzing: true));

    final result = await _journalFacade.analyzeJournalEntryStatsUseCase(entry);

    emit(state.copyWith(isAnalyzing: false));

    switch (result) {
      case Success(:final value):
        _snackBarService.showSnackBar(
          message: value.hasAiStatChanges
              ? 'AI analysis completed. Stats were updated.'
              : 'Analyzed: no relevant stat changes.',
          type: SnackBarType.success,
        );
        add(JournalEntryDetailBlocEvent.loadEntry(_entryId));
      case Failure(:final message):
        _snackBarService.showSnackBar(
          message: message,
          type: SnackBarType.error,
        );
    }
  }

  Future<void> _onDeleteEntry(
    _DeleteEntryEvent event,
    Emitter<JournalEntryDetailBlocState> emit,
  ) async {
    if (state.entry == null) return;

    final result = await _journalFacade.deleteJournalEntryUsecase(
      state.entry!,
    );

    switch (result) {
      case Success():
        emit(state.copyWith(status: JournalEntryDetailStatus.deleted));
        _snackBarService.showSnackBar(
          message: 'Journal entry deleted successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete journal entry. Please try again.',
          type: SnackBarType.error,
        );
    }
  }
}
