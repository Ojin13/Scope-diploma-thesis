import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/timeline/domain/models/timeline_data.dart';

import 'package:scope/features/timeline/domain/services/timeline_service.dart';

part 'timeline_bloc_event.dart';
part 'timeline_bloc_state.dart';
part 'timeline_bloc.freezed.dart';

@singleton
class TimelineBloc extends Bloc<TimelineBlocEvent, TimelineBlocState> {
  TimelineBloc({required TimelineService timelineService})
    : _timelineService = timelineService,
      super(TimelineBlocState(timelineData: TimelineData.init())) {
    on<TimelineBlocEvent>(_onEvent);

    add(const TimelineBlocEvent.watchTimelineData());
  }

  final TimelineService _timelineService;

  Future<void> _onEvent(
    TimelineBlocEvent event,
    Emitter<TimelineBlocState> emit,
  ) async {
    await event.map(
      setCurrentFocusDate: (e) => _setCurrentFocusDate(e, emit),
      setCurrentDate: (e) => _setCurrentDate(e, emit),
      setTimelineMode: (e) => _setTimelineMode(e, emit),
      watchTimelineData: (e) => _watchTimelineData(e, emit),
    );
  }

  Future<void> _setCurrentFocusDate(
    _SetCurrentFocusDateEvent event,
    Emitter<TimelineBlocState> emit,
  ) async {
    _timelineService.updateTimelineState(focusDate: event.date);
  }

  Future<void> _setCurrentDate(
    _SetCurrentDateEvent event,
    Emitter<TimelineBlocState> emit,
  ) async {
    _timelineService.updateTimelineState(selectedDate: event.date);
  }

  Future<void> _setTimelineMode(
    _SetTimelineModeEvent event,
    Emitter<TimelineBlocState> emit,
  ) async {
    _timelineService.updateTimelineState(mode: event.mode);
  }

  Future<void> _watchTimelineData(
    _WatchTimelineDataEvent event,
    Emitter<TimelineBlocState> emit,
  ) async {
    await emit.forEach(
      _timelineService.timelineStream,
      onData: (TimelineData data) {
        return state.copyWith(timelineData: data);
      },
    );
  }
}
