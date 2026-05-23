import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit_timer.freezed.dart';

// In-memory only. Lost on app restart by design.
@freezed
sealed class HabitTimer with _$HabitTimer {
  // Stopwatch supports pause/resume. When paused, runningSinceUtc is null
  // and accumulated holds all the time tracked so far. When running,
  // elapsed = accumulated + (now - runningSinceUtc).
  const factory HabitTimer.stopwatch({
    required String habitId,
    required DateTime? runningSinceUtc,
    @Default(Duration.zero) Duration accumulated,
  }) = StopwatchHabitTimer;

  const factory HabitTimer.countdown({
    required String habitId,
    required DateTime startedAtUtc,
    required Duration duration,
    required int notificationId,
  }) = CountdownHabitTimer;

  const HabitTimer._();

  String get habitIdValue => switch (this) {
    StopwatchHabitTimer(:final habitId) => habitId,
    CountdownHabitTimer(:final habitId) => habitId,
  };

  Duration get elapsed => switch (this) {
    StopwatchHabitTimer(:final runningSinceUtc, :final accumulated) =>
      runningSinceUtc == null
          ? accumulated
          : accumulated + _safeDiff(runningSinceUtc),
    CountdownHabitTimer(:final startedAtUtc) => _safeDiff(startedAtUtc),
  };

  Duration get remaining => switch (this) {
    StopwatchHabitTimer() => Duration.zero,
    CountdownHabitTimer(:final duration) => () {
      final left = duration - elapsed;
      return left.isNegative ? Duration.zero : left;
    }(),
  };

  bool get isFinishedCountdown => switch (this) {
    StopwatchHabitTimer() => false,
    CountdownHabitTimer() => remaining == Duration.zero,
  };

  bool get isPaused => switch (this) {
    StopwatchHabitTimer(:final runningSinceUtc) => runningSinceUtc == null,
    CountdownHabitTimer() => false,
  };

  static Duration _safeDiff(DateTime sinceUtc) {
    final diff = MockableDate.utcNow().difference(sinceUtc);
    return diff.isNegative ? Duration.zero : diff;
  }
}
