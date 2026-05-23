import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/services/adventure_board_facade.dart';
import 'package:scope/features/adventure_board/presentation/models/adventure_quest_view_data.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'adventure_board_bloc.freezed.dart';
part 'adventure_board_bloc_event.dart';
part 'adventure_board_bloc_state.dart';

@injectable
class AdventureBoardBloc
    extends Bloc<AdventureBoardBlocEvent, AdventureBoardBlocState> {
  AdventureBoardBloc(
    this._facade,
    this._habitRepository,
    this._snackBarService,
    this._dayChangeService,
  ) : super(const AdventureBoardBlocState()) {
    on<AdventureBoardBlocEvent>(_onEvent);
  }

  final AdventureBoardFacade _facade;
  final HabitRepository _habitRepository;
  final SnackBarService _snackBarService;
  final DayChangeService _dayChangeService;

  Timer? _revealTimer;

  // last stream emission, replayed when the reveal timer fires
  _CombinedData? _lastData;

  @override
  Future<void> close() {
    _revealTimer?.cancel();
    return super.close();
  }

  Future<void> _onEvent(
    AdventureBoardBlocEvent event,
    Emitter<AdventureBoardBlocState> emit,
  ) async {
    switch (event) {
      case _WatchQuests():
        await _onWatchQuests(emit);
      case _RetryWatch():
        add(const AdventureBoardBlocEvent.watchQuests());
      case _ActivateQuest(:final quest):
        await _onActivateQuest(quest, emit);
      case _RetryQuest(:final quest):
        await _onRetryQuest(quest, emit);
      case _CancelQuest(:final quest):
        await _onCancelQuest(quest, emit);
      case _RefreshVisibility():
        _onRefreshVisibility(emit);
    }
  }

  Future<void> _onWatchQuests(Emitter<AdventureBoardBlocState> emit) async {
    emit(state.copyWith(blocStatus: AdventureBoardBlocStatus.loading));

    // on every day change: ensure quests exist, then combine streams
    final combinedStream = _dayChangeService.dayChangeStream
        .switchMap<_CombinedData>((_) {
          return Stream.fromFuture(
            _facade.dailyQuestService.ensureTodaysQuestsExist(),
          ).asyncExpand((ensureResult) {
            if (ensureResult is Failure) {
              return Stream<_CombinedData>.error(
                'Failed to ensure quests',
              );
            }

            final questStreamResult = _facade.dailyQuestService.questsStream;
            if (questStreamResult is Failure) {
              return Stream<_CombinedData>.error(
                'Failed to get quest stream',
              );
            }

            final habitStreamResult = _habitRepository.getHydratedStream();
            if (habitStreamResult is Failure) {
              return Stream<_CombinedData>.error(
                'Failed to get habit stream',
              );
            }

            return Rx.combineLatest2(
              questStreamResult.getValue()!,
              habitStreamResult.getValue()!,
              (List<AdventureQuest> quests, List<Habit> habits) =>
                  _CombinedData(quests: quests, habits: habits),
            );
          });
        });

    await emit.forEach(
      combinedStream,
      onData: (_CombinedData data) {
        _lastData = data;
        return _buildStateFromData(data);
      },
      onError: (error, stackTrace) {
        _snackBarService.showSnackBar(
          message: 'Failed to load quests. Please try again.',
          type: SnackBarType.error,
        );
        return state.copyWith(blocStatus: AdventureBoardBlocStatus.error);
      },
    );
  }

  Future<void> _onActivateQuest(
    AdventureQuest quest,
    Emitter<AdventureBoardBlocState> emit,
  ) async {
    if (state.inFlightQuestIds.contains(quest.id)) {
      return;
    }

    final updatedInFlight = <String>{...state.inFlightQuestIds, quest.id};
    emit(state.copyWith(inFlightQuestIds: updatedInFlight));

    final result = await _facade.dailyQuestService.activateQuest(quest);

    switch (result) {
      case Success():
        break;
      case Failure(:final message):
        final isAlreadyActive = message == 'Another quest is already active';
        _snackBarService.showSnackBar(
          message: isAlreadyActive
              ? 'Another quest is already active.'
              : 'Failed to activate quest. Please try again.',
          type: SnackBarType.error,
        );
    }

    final clearedInFlight = <String>{...state.inFlightQuestIds}
      ..remove(quest.id);
    emit(state.copyWith(inFlightQuestIds: clearedInFlight));
  }

  Future<void> _onRetryQuest(
    AdventureQuest quest,
    Emitter<AdventureBoardBlocState> emit,
  ) async {
    if (state.inFlightQuestIds.contains(quest.id)) {
      return;
    }

    final updatedInFlight = <String>{...state.inFlightQuestIds, quest.id};
    emit(state.copyWith(inFlightQuestIds: updatedInFlight));

    final result = await _facade.retryAdventureQuestUseCase.call(quest);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Retry unlocked for ${quest.retryCost} gold.',
          type: SnackBarType.success,
        );
      case Failure(:final message):
        final isInsufficientGold = message == 'Insufficient gold';
        _snackBarService.showSnackBar(
          message: isInsufficientGold
              ? 'Not enough gold (${quest.retryCost}g required).'
              : 'Failed to retry quest. Please try again.',
          type: SnackBarType.error,
        );
    }

    final clearedInFlight = <String>{...state.inFlightQuestIds}
      ..remove(quest.id);
    emit(state.copyWith(inFlightQuestIds: clearedInFlight));
  }

  Future<void> _onCancelQuest(
    AdventureQuest quest,
    Emitter<AdventureBoardBlocState> emit,
  ) async {
    if (state.inFlightQuestIds.contains(quest.id)) {
      return;
    }

    final updatedInFlight = <String>{...state.inFlightQuestIds, quest.id};
    emit(state.copyWith(inFlightQuestIds: updatedInFlight));

    final result = await _facade.dailyQuestService.cancelQuest(quest);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Quest cancelled.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to cancel quest. Please try again.',
          type: SnackBarType.error,
        );
    }

    final clearedInFlight = <String>{...state.inFlightQuestIds}
      ..remove(quest.id);
    emit(state.copyWith(inFlightQuestIds: clearedInFlight));
  }

  int _countTodayGoodHabitCompletions(List<Habit> habits, DateTime today) {
    var count = 0;
    for (final habit in habits) {
      if (habit.isBadHabit || habit.isDeleted) {
        continue;
      }
      final hasCompletionToday = habit.completionLogs.any(
        (log) => !log.isDeleted && log.createdAt.isSameDay(today),
      );
      if (hasCompletionToday) {
        count++;
      }
    }
    return count;
  }

  void _scheduleRevealTimer(List<AdventureQuest> allQuests, DateTime now) {
    _revealTimer?.cancel();
    _revealTimer = null;

    DateTime? nextReveal;
    for (final quest in allQuests) {
      if (now.isBefore(quest.revealAt)) {
        if (nextReveal == null || quest.revealAt.isBefore(nextReveal)) {
          nextReveal = quest.revealAt;
        }
      }
    }

    if (nextReveal == null) {
      return;
    }

    // one second buffer so the moment has definitely passed
    final delay = nextReveal.difference(now) + const Duration(seconds: 1);
    _revealTimer = Timer(delay, () {
      if (!isClosed) {
        add(const AdventureBoardBlocEvent.refreshVisibility());
      }
    });
  }

  void _onRefreshVisibility(Emitter<AdventureBoardBlocState> emit) {
    final data = _lastData;
    if (data == null) {
      return;
    }
    emit(_buildStateFromData(data));
  }

  AdventureBoardBlocState _buildStateFromData(_CombinedData data) {
    final now = MockableDate.utcNow();
    final nonDeletedQuests = data.quests.where((q) => !q.isDeleted).toList();

    final visibleQuests = nonDeletedQuests
        .where((q) => !now.isBefore(q.revealAt))
        .toList();

    final today = MockableDate.localNow();
    final todayGoodCompletions = _countTodayGoodHabitCompletions(
      data.habits,
      today,
    );

    final activatedToday = nonDeletedQuests
        .where((q) => q.timerEndTime != null)
        .length;

    final availableActivations = kDebugMode
        ? 999
        : max(0, todayGoodCompletions - activatedToday);

    final hasActiveQuest = visibleQuests.any((q) => q.isActive);

    final viewData = visibleQuests.map((quest) {
      final viewState = _computeViewState(
        quest: quest,
        hasActiveQuest: hasActiveQuest,
        availableActivations: availableActivations,
      );
      return AdventureQuestViewData(quest: quest, viewState: viewState);
    }).toList();

    _scheduleRevealTimer(nonDeletedQuests, now);

    return state.copyWith(
      blocStatus: AdventureBoardBlocStatus.loaded,
      quests: viewData,
      availableActivations: availableActivations,
    );
  }

  QuestViewState _computeViewState({
    required AdventureQuest quest,
    required bool hasActiveQuest,
    required int availableActivations,
  }) {
    if (quest.isCompleted && quest.isVictory) {
      return QuestViewState.completed;
    }
    if (quest.isDefeated) {
      return QuestViewState.defeated;
    }
    if (quest.isTimerRunning) {
      return QuestViewState.timerRunning;
    }
    if (quest.isReadyToFight) {
      return QuestViewState.readyToFight;
    }
    if (availableActivations <= 0) {
      return QuestViewState.locked;
    }
    if (hasActiveQuest) {
      return QuestViewState.blockedByActive;
    }
    return QuestViewState.available;
  }
}

class _CombinedData {
  const _CombinedData({required this.quests, required this.habits});

  final List<AdventureQuest> quests;
  final List<Habit> habits;
}
