import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/whats_new/domain/models/whats_new_item.dart';
import 'package:scope/features/whats_new/domain/usecases/get_last_seen_whats_new_at_usecase.dart';
import 'package:scope/features/whats_new/domain/usecases/get_whats_new_items_usecase.dart';
import 'package:scope/features/whats_new/domain/usecases/mark_whats_new_as_seen_usecase.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

part 'whats_new_bloc.freezed.dart';
part 'whats_new_bloc_event.dart';
part 'whats_new_bloc_state.dart';

@lazySingleton
class WhatsNewBloc extends Bloc<WhatsNewBlocEvent, WhatsNewBlocState> {
  WhatsNewBloc(this._getItems, this._getLastSeenAt, this._markAsSeen)
    : super(const WhatsNewBlocState()) {
    on<WhatsNewBlocEvent>(_onEvent);
    // auto-load so the homepage unseen-dot shows without opening the page
    add(const WhatsNewBlocEvent.load());
  }

  final GetWhatsNewItemsUseCase _getItems;
  final GetLastSeenWhatsNewAtUseCase _getLastSeenAt;
  final MarkWhatsNewAsSeenUseCase _markAsSeen;

  Future<void> _onEvent(
    WhatsNewBlocEvent event,
    Emitter<WhatsNewBlocState> emit,
  ) async {
    switch (event) {
      case _Load():
        await _onLoad(emit);
      case _MarkAsSeen():
        await _onMarkAsSeen(emit);
    }
  }

  Future<void> _onLoad(Emitter<WhatsNewBlocState> emit) async {
    emit(state.copyWith(status: WhatsNewBlocStatus.loading));

    final lastSeenResult = await _getLastSeenAt();
    final prefsLastSeenAt = switch (lastSeenResult) {
      Success(:final value) => value,
      Failure() => null,
    };

    final result = await _getItems();
    // don't clobber a newer stamp written by a concurrent markAsSeen
    final resolvedLastSeenAt = _pickLater(state.lastSeenAt, prefsLastSeenAt);

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            status: WhatsNewBlocStatus.loaded,
            items: value,
            lastSeenAt: resolvedLastSeenAt,
          ),
        );
      case Failure():
        emit(
          state.copyWith(
            status: WhatsNewBlocStatus.error,
            lastSeenAt: resolvedLastSeenAt,
          ),
        );
    }
  }

  Future<void> _onMarkAsSeen(Emitter<WhatsNewBlocState> emit) async {
    final result = await _markAsSeen(_computeSeenStamp());
    if (result case Success(:final value)) {
      emit(state.copyWith(lastSeenAt: value));
    }
  }

  static DateTime? _pickLater(DateTime? a, DateTime? b) {
    if (a == null) {
      return b;
    }
    if (b == null) {
      return a;
    }
    return a.isAfter(b) ? a : b;
  }

  // use max of now and newest item so the dot clears even with clock drift
  // or future-dated posts, newer items published later still count as unseen
  DateTime _computeSeenStamp() {
    final now = MockableDate.utcNow();
    final newest = state.items.fold<DateTime?>(
      null,
      (acc, item) =>
          acc == null || item.publishedAt.isAfter(acc) ? item.publishedAt : acc,
    );
    if (newest != null && newest.isAfter(now)) {
      return newest;
    }
    return now;
  }
}
