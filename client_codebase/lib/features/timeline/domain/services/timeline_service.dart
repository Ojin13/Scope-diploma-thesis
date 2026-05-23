import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/timeline/domain/models/timeline_data.dart';

// Provides a reactive stream of Timeline data.
// Listened to by multiple blocs in the UI. Serves as a single source of truth
// for timeline-related settings and state.
@LazySingleton()
class TimelineService {
  final _timelineController = BehaviorSubject<TimelineData>.seeded(
    TimelineData.init(),
  );

  Stream<TimelineData> get timelineStream => _timelineController.stream;
  TimelineData get currentData => _timelineController.value;

  void updateTimelineState({
    DateTime? selectedDate,
    TimelineMode? mode,
    DateTime? focusDate,
  }) {
    final currentData = _timelineController.value;
    final updatedData = currentData.copyWith(
      selectedDate: selectedDate ?? currentData.selectedDate,
      focusDate: focusDate ?? currentData.focusDate,
      timelineMode: mode ?? currentData.timelineMode,
    );

    _timelineController.add(updatedData);
  }
}
