import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit_interval.freezed.dart';

@freezed
abstract class HabitInterval with _$HabitInterval implements BaseModel {
  factory HabitInterval({
    required String id,
    required GoalIntervalType goalIntervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required String showHabitOnDays,
    required double completionGoal,
    required String habitUnitId,
    required String goalUnitId,
    required bool isDeleted,
    String? habitId,
    // Reserved for default habit intervals common for all users (eg daily, weekly, monthly...)
    @Default(false) bool isGlobal,
    // Template intervals belong to custom premade habits (habitId=null, userId=null).
    // They are fetched on-demand via Step 4 sync, never via the regular sync query.
    @Default(false) bool isTemplate,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _HabitInterval;
  // Provide default values for dynamic fields
  HabitInterval._({
    DateTime? createdAt,
    DateTime? updatedAtUtc,
    DateTime? startDate,
  }) : createdAt = createdAt ?? MockableDate.localNow(),
       updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow(),
       startDate = startDate ?? MockableDate.localNow();

  factory HabitInterval.empty(String id) {
    return HabitInterval(
      id: id,
      goalIntervalType: GoalIntervalType.perDay,
      showHabitIntervalType: ShowHabitIntervalType.daily,
      showHabitOnDays: '1',
      completionGoal: 1,
      habitUnitId: '',
      goalUnitId: '',
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
  @override
  final DateTime startDate;
}

extension HabitIntervalX on HabitInterval {
  DateTime calculateStartDate({GoalIntervalType? customIntervalType}) {
    var startDate = MockableDate.localNow();
    customIntervalType ??= goalIntervalType;

    if (customIntervalType == GoalIntervalType.perDay) {
      startDate = MockableDate.localNow().getStartOfDay();
    }

    if (customIntervalType == GoalIntervalType.perWeek) {
      startDate = MockableDate.localNow().getStartOfWeek();
    }

    if (customIntervalType == GoalIntervalType.perMonth) {
      startDate = MockableDate.localNow().getStartOfMonth();
    }

    return startDate;
  }

  DateTime calculateEndDate({GoalIntervalType? customIntervalType}) {
    var endDate = MockableDate.localNow();
    customIntervalType ??= goalIntervalType;

    if (customIntervalType == GoalIntervalType.perDay) {
      // When ending daily goal interval, set the end of the current interval to
      // yesterday, not today, as today will be covered with the new interval
      endDate = MockableDate.localNow().previousDay().getEndOfDay();
    }

    if (customIntervalType == GoalIntervalType.perWeek) {
      // When ending weekly goal interval, we need to check if today is the first day
      // of the week (Monday). If it is, then we set its end date to last week Sunday.
      // Otherwise, the weekly goal interval would end at the end of the current week,
      // and it would not show on any day of the current week as the new interval would
      // be shown starting from monday...

      if (MockableDate.localNow().weekday == DateTime.monday) {
        LoggerService.logDebug(
          'Ending weekly interval on Monday -> setting end date to last week Sunday',
        );
        endDate = MockableDate.localNow().previousDay().getEndOfWeek();
      } else {
        endDate = MockableDate.localNow().getEndOfWeek();
      }
    }

    if (customIntervalType == GoalIntervalType.perMonth) {
      // When ending monthly goal interval, we need to check if today is the first day
      // of the month. If it is, then we set its end date to last day of previous month.
      // Otherwise, the monthly goal interval would end at the end of the current month,
      // and it would not show on any day of the current month as the new interval would
      // be shown starting from first day of the month...
      if (MockableDate.localNow().day == 1) {
        LoggerService.logDebug(
          'Ending monthly interval on the first day of the month -> setting end date to last day of previous month',
        );
        endDate = MockableDate.localNow()
            .getLastDayOfPreviousMonth()
            .getEndOfDay();
      } else {
        endDate = MockableDate.localNow().getEndOfMonth();
      }
    }

    return endDate;
  }

  String getIntervalReadableName() {
    switch (goalIntervalType) {
      case GoalIntervalType.perDay:
        return 'day';
      case GoalIntervalType.perWeek:
        return 'week';
      case GoalIntervalType.perMonth:
        return 'month';
    }
  }
}
