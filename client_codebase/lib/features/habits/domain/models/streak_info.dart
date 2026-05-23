import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

part 'streak_info.freezed.dart';

// streak count paired with its interval type since daily, weekly and monthly
// streaks are not interchangeable
@freezed
abstract class StreakInfo with _$StreakInfo {
  const factory StreakInfo({
    required int count,
    required GoalIntervalType intervalType,
  }) = _StreakInfo;
  const StreakInfo._();

  factory StreakInfo.zero(GoalIntervalType intervalType) {
    return StreakInfo(count: 0, intervalType: intervalType);
  }
}
