import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/checklist/domain/services/checklist_facade.dart';
import 'package:scope_core/scope_core.dart';

part 'checklist_bloc_event.dart';
part 'checklist_bloc_state.dart';
part 'checklist_bloc.freezed.dart';

@singleton
class ChecklistBloc extends Bloc<ChecklistBlocEvent, ChecklistBlocState> {
  ChecklistBloc({
    required ChecklistFacade checklistFacade,
  }) : _checklistFacade = checklistFacade,
       super(const ChecklistBlocState()) {
    on<ChecklistBlocEvent>(_onEvent);

    add(const ChecklistBlocEvent.watchItems());
  }

  final ChecklistFacade _checklistFacade;
  bool _seedingInProgress = false;

  Future<void> _onEvent(
    ChecklistBlocEvent event,
    Emitter<ChecklistBlocState> emit,
  ) async {
    await event.map(
      watchItems: (e) => _onWatchItems(e, emit),
      seedItems: (e) => _onSeedItems(e, emit),
      completeItem: (e) => _onCompleteItem(e, emit),
      retrySeeding: (e) => _onRetrySeeding(e, emit),
    );
  }

  Future<void> _onWatchItems(
    _WatchItemsEvent event,
    Emitter<ChecklistBlocState> emit,
  ) async {
    final checklistResult = await _checklistFacade.getChecklistCompletedUseCase(
      NoParams(),
    );
    final initialHasCompleted = switch (checklistResult) {
      Success(:final value) => value,
      Failure() => false,
    };
    if (initialHasCompleted) {
      emit(state.copyWith(hasCompletedChecklist: true));
    }

    final result = _checklistFacade.getAllChecklistItemsUseCase(NoParams());

    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<ChecklistItem> items) {
            final sortedItems = List<ChecklistItem>.from(items)
              ..sort(
                (a, b) =>
                    checklistDefinitions[a.itemType]!.displayOrder.compareTo(
                      checklistDefinitions[b.itemType]!.displayOrder,
                    ),
              );

            final hasCompleted = state.hasCompletedChecklist;

            if (sortedItems.isEmpty && !hasCompleted && !_seedingInProgress) {
              add(const ChecklistBlocEvent.seedItems());
            }

            final allCompleted =
                sortedItems.isNotEmpty &&
                sortedItems.every((item) => item.isCompleted);

            if (allCompleted && !hasCompleted) {
              _onAllItemsCompleted();
            }

            return state.copyWith(
              items: sortedItems,
              status: ChecklistBlocStatus.loaded,
              hasCompletedChecklist: hasCompleted || allCompleted,
            );
          },
        );
      case Failure():
        emit(state.copyWith(status: ChecklistBlocStatus.error));
    }
  }

  Future<void> _onSeedItems(
    _SeedItemsEvent event,
    Emitter<ChecklistBlocState> emit,
  ) async {
    if (_seedingInProgress) {
      return;
    }
    _seedingInProgress = true;

    await _checklistFacade.seedChecklistItemsUseCase(NoParams());

    _seedingInProgress = false;
  }

  Future<void> _onCompleteItem(
    _CompleteItemEvent event,
    Emitter<ChecklistBlocState> emit,
  ) async {
    await _checklistFacade.completeChecklistItemUseCase(event.itemType);
  }

  Future<void> _onRetrySeeding(
    _RetrySeedingEvent event,
    Emitter<ChecklistBlocState> emit,
  ) async {
    // restart the stream so the seed check reruns with the now-available user
    if (state.items.isEmpty && !state.hasCompletedChecklist) {
      add(const ChecklistBlocEvent.watchItems());
    }
  }

  void _onAllItemsCompleted() {
    // analytics is fired inside the use-case, don't double-log here
    unawaited(
      _checklistFacade.markChecklistCompleteUseCase(NoParams()),
    );
  }
}
