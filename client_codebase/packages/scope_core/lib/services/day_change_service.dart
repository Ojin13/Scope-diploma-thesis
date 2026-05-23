import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/utils/mockable_date.dart';

// Stream that fires at local midnight. Emits the start of the new day.
// Used to recalc stats, apply daily penalties, refresh daily data.
@LazySingleton()
class DayChangeService {
  DayChangeService() {
    _initializeDayChangeListener();
  }
  final _dayChangeController = BehaviorSubject<DateTime>.seeded(
    MockableDate.localNow().getStartOfDay(),
  );

  Timer? _timer;
  DateTime? _lastEmittedDay;

  Stream<DateTime> get dayChangeStream => _dayChangeController.stream;

  void _initializeDayChangeListener() {
    final initialValue = MockableDate.localNow().getStartOfDay();
    _lastEmittedDay = initialValue;
    _dayChangeController.add(initialValue);

    _scheduleNextMidnight();
  }

  void _scheduleNextMidnight() {
    final now = MockableDate.localNow();
    final startOfToday = now.getStartOfDay();
    final nextMidnight = startOfToday.nextDay();

    final durationUntilMidnight = nextMidnight.difference(now);

    _timer?.cancel();
    _timer = Timer(durationUntilMidnight, () {
      _onDayChange();
      _scheduleNextMidnight();
    });
  }

  void _onDayChange() {
    final now = MockableDate.localNow();
    final startOfDay = now.getStartOfDay();

    if (_lastEmittedDay == null || !startOfDay.isSameDay(_lastEmittedDay!)) {
      _lastEmittedDay = startOfDay;
      _dayChangeController.add(startOfDay);
    }
  }

  void dispose() {
    _timer?.cancel();
    _dayChangeController.close();
  }
}
