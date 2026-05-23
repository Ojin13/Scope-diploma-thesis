import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit_completion_statistics.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/usecases/dto/journal_habit_statistics_dto.dart';
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_creation_dto.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/services/task_facade.dart';
import 'package:scope/features/tasks/domain/usecases/dto/journal_task_suggestion_dto.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'create_journal_entry_bloc.freezed.dart';
part 'create_journal_entry_bloc_event.dart';
part 'create_journal_entry_bloc_state.dart';

@injectable
class CreateJournalEntryBloc
    extends Bloc<CreateJournalEntryBlocEvent, CreateJournalEntryBlocState> {
  CreateJournalEntryBloc({
    required JournalEntryFacade facade,
    required SnackBarService snackBarService,
    required TaskFacade taskFacade,
    required HabitFacade habitFacade,
  }) : _facade = facade,
       _snackBarService = snackBarService,
       _taskFacade = taskFacade,
       _habitFacade = habitFacade,
       super(const CreateJournalEntryBlocState()) {
    on<CreateJournalEntryBlocEvent>(_onEvent);
  }

  final JournalEntryFacade _facade;
  final SnackBarService _snackBarService;
  final TaskFacade _taskFacade;
  final HabitFacade _habitFacade;

  Future<void> _onEvent(
    CreateJournalEntryBlocEvent event,
    Emitter<CreateJournalEntryBlocState> emit,
  ) async {
    await event.map(
      createEntry: (e) => _onCreateEntry(e, emit),
      watchTaskSuggestions: (e) => _onWatchTaskSuggestions(e, emit),
      watchHabitStatistics: (e) => _onWatchHabitStatistics(e, emit),
    );
  }

  Future<void> _onCreateEntry(
    _CreateEntryEvent event,
    Emitter<CreateJournalEntryBlocState> emit,
  ) async {
    emit(state.copyWith(status: CreateJournalEntryStatus.saving));

    final dto = JournalEntryCreationDto(
      headline: event.headline.trimRight(),
      content: event.content.trimRight(),
      timePeriodType: event.timePeriod.timePeriodType,
      timePeriodValue: event.timePeriod.timeValue,
      purpose: event.purpose,
      goalId: event.goalId,
    );

    final result = await _facade.createJournalEntryUsecase(dto);

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            status: CreateJournalEntryStatus.success,
            createdEntryId: value,
          ),
        );
        _snackBarService.showSnackBar(
          message: 'Journal entry created successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        emit(state.copyWith(status: CreateJournalEntryStatus.error));
        _snackBarService.showSnackBar(
          message: 'Failed to create journal entry.',
          type: SnackBarType.error,
        );
    }
  }

  Future<void> _onWatchTaskSuggestions(
    _WatchTaskSuggestionsEvent event,
    Emitter<CreateJournalEntryBlocState> emit,
  ) async {
    final dto = JournalTaskSuggestionDto(timePeriod: event.timePeriod);

    final result = await _taskFacade.getTasksForJournalSuggestionUsecase(dto);

    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (tasks) => state.copyWith(suggestedTasks: tasks),
          onError: (e, stackTrace) {
            LoggerService.logError(
              'Failed to watch task suggestions',
              e,
              stackTrace,
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchHabitStatistics(
    _WatchHabitStatisticsEvent event,
    Emitter<CreateJournalEntryBlocState> emit,
  ) async {
    final dto = JournalHabitStatisticsDto(timePeriod: event.timePeriod);

    final result = await _habitFacade
        .getHabitStatisticsForJournalSuggestionUsecase(dto);

    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (statistics) => state.copyWith(habitStatistics: statistics),
          onError: (e, stackTrace) {
            LoggerService.logError(
              'Failed to watch habit statistics',
              e,
              stackTrace,
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }
}
