import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'timeline_data.freezed.dart';

enum TimelineMode { day, week, month }

@freezed
abstract class TimelineData with _$TimelineData {
  const factory TimelineData({
    required DateTime selectedDate,
    required DateTime focusDate,
    required TimelineMode timelineMode,
  }) = _TimelineData;

  factory TimelineData.init() {
    return TimelineData(
      selectedDate: MockableDate.localNow(),
      focusDate: MockableDate.localNow(),
      timelineMode: TimelineMode.day,
    );
  }
}
