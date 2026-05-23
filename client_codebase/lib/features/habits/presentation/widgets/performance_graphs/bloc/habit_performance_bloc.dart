import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/services/habit_unit_conversion_service.dart';
import 'package:scope/features/habits/domain/usecases/get_habit_all_time_max_usecase.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/dto/habit_performance_chart_point.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/services/unit_converter_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit_performance_bloc.freezed.dart';
part 'habit_performance_bloc_event.dart';
part 'habit_performance_bloc_state.dart';

const _daysPerWeekWindow = 7;
const _daysPerMonthWindow = 30;
const _monthsPerYearWindow = 12;

@injectable
class HabitPerformanceBloc
    extends Bloc<HabitPerformanceBlocEvent, HabitPerformanceBlocState> {
  HabitPerformanceBloc({required HabitFacade habitFacade})
    : _habitFacade = habitFacade,
      super(const HabitPerformanceBlocState()) {
    on<HabitPerformanceBlocEvent>(_onEvent);
  }

  final HabitFacade _habitFacade;
  Habit? _habit;

  Future<void> _onEvent(
    HabitPerformanceBlocEvent event,
    Emitter<HabitPerformanceBlocState> emit,
  ) async {
    await event.map(
      initialize: (e) => _onInitialize(e, emit),
      changePeriodType: (e) => _onChangePeriodType(e, emit),
      changeChartType: (e) => _onChangeChartType(e, emit),
      pageChanged: (e) => _onPageChanged(e, emit),
      ensurePageLoaded: (e) => _onEnsurePageLoaded(e, emit),
    );
  }

  Future<void> _onInitialize(
    _InitializeEvent event,
    Emitter<HabitPerformanceBlocState> emit,
  ) async {
    final allHabitsResult = await _habitFacade.getAllHabitsUseCase(NoParams());

    switch (allHabitsResult) {
      case Failure():
        emit(state.copyWith(blocStatus: HabitPerformanceBlocStatus.error));
        return;
      case Success(:final value):
        final habitStream = value.map(
          (habits) => habits.firstWhereOrNull((h) => h.id == event.habitId),
        );

        await emit.forEach(
          habitStream,
          onData: (habit) {
            if (habit == null) {
              return state.copyWith(
                blocStatus: HabitPerformanceBlocStatus.error,
              );
            }
            _habit = habit;
            return _rebuildStateForHabit(habit, state);
          },
          onError: (error, stackTrace) {
            if (state.blocStatus != HabitPerformanceBlocStatus.error) {
              LoggerService.logError(
                'Habit performance stream error',
                error,
                stackTrace,
              );
            }
            return state.copyWith(blocStatus: HabitPerformanceBlocStatus.error);
          },
        );
    }
  }

  Future<void> _onChangePeriodType(
    _ChangePeriodTypeEvent event,
    Emitter<HabitPerformanceBlocState> emit,
  ) async {
    final habit = _habit;
    if (habit == null) {
      emit(state.copyWith(selectedPeriodType: event.periodType));
      return;
    }
    var next = state.copyWith(selectedPeriodType: event.periodType);
    next = _ensurePagesLoadedAround(habit, next, event.periodType);
    next = _withHeaderStats(habit, next);
    emit(next);
  }

  Future<void> _onChangeChartType(
    _ChangeChartTypeEvent event,
    Emitter<HabitPerformanceBlocState> emit,
  ) async {
    emit(state.copyWith(chartType: event.chartType));
  }

  Future<void> _onPageChanged(
    _PageChangedEvent event,
    Emitter<HabitPerformanceBlocState> emit,
  ) async {
    final habit = _habit;
    if (habit == null) return;

    final nextIndex = event.pageIndex < 0 ? 0 : event.pageIndex;
    var next = state;
    switch (event.periodType) {
      case TimePeriodType.week:
        next = next.copyWith(pageIndexForWeek: nextIndex);
      case TimePeriodType.month:
        next = next.copyWith(pageIndexForMonth: nextIndex);
      case TimePeriodType.year:
        next = next.copyWith(pageIndexForYear: nextIndex);
      case TimePeriodType.day:
        return;
    }
    next = _ensurePagesLoadedAround(habit, next, event.periodType);
    if (next.selectedPeriodType == event.periodType) {
      next = _withHeaderStats(habit, next);
    }
    emit(next);
  }

  Future<void> _onEnsurePageLoaded(
    _EnsurePageLoadedEvent event,
    Emitter<HabitPerformanceBlocState> emit,
  ) async {
    final habit = _habit;
    if (habit == null) return;
    if (state.pageData(event.periodType, event.pageIndex) != null) return;
    emit(_withPageLoaded(habit, state, event.periodType, event.pageIndex));
  }

  // Full rebuild on habit stream emit: recompute all-time max + maxPageIndex
  // per tab, clamp current page indices, clear cache, prefetch current page
  // of the active tab (and its neighbors), and refresh header stats.
  HabitPerformanceBlocState _rebuildStateForHabit(
    Habit habit,
    HabitPerformanceBlocState current,
  ) {
    try {
      final allTimeMaxWeek = _allTimeMax(habit, TimePeriodType.week);
      final allTimeMaxMonth = _allTimeMax(habit, TimePeriodType.month);
      final allTimeMaxYear = _allTimeMax(habit, TimePeriodType.year);

      var next = current.copyWith(
        blocStatus: HabitPerformanceBlocStatus.loaded,
        habitId: habit.id,
        unitName: habit.habitUnit.name,
        sharedMaxYForWeek: allTimeMaxWeek,
        sharedMaxYForMonth: allTimeMaxMonth,
        sharedMaxYForYear: allTimeMaxYear,
        pageDataCache: const {},
      );

      next = _ensurePagesLoadedAround(habit, next, next.selectedPeriodType);
      next = _withHeaderStats(habit, next);
      return next;
    } on Exception catch (e, stackTrace) {
      if (current.blocStatus != HabitPerformanceBlocStatus.error) {
        LoggerService.logError(
          'Failed to rebuild habit performance state',
          e,
          stackTrace,
        );
      }
      return current.copyWith(blocStatus: HabitPerformanceBlocStatus.error);
    }
  }

  HabitPerformanceBlocState _ensurePagesLoadedAround(
    Habit habit,
    HabitPerformanceBlocState s,
    TimePeriodType periodType,
  ) {
    final active = switch (periodType) {
      TimePeriodType.week => s.pageIndexForWeek,
      TimePeriodType.month => s.pageIndexForMonth,
      TimePeriodType.year => s.pageIndexForYear,
      TimePeriodType.day => 0,
    };
    var next = s;
    for (final p in [active - 1, active, active + 1]) {
      if (p < 0) continue;
      if (next.pageData(periodType, p) != null) continue;
      next = _withPageLoaded(habit, next, periodType, p);
    }
    return next;
  }

  HabitPerformanceBlocState _withPageLoaded(
    Habit habit,
    HabitPerformanceBlocState s,
    TimePeriodType periodType,
    int pageIndex,
  ) {
    final points = _buildPageData(habit, periodType, pageIndex);
    final nextCache =
        <TimePeriodType, Map<int, List<HabitPerformanceChartPoint>>>{
          for (final entry in s.pageDataCache.entries)
            entry.key: Map<int, List<HabitPerformanceChartPoint>>.from(
              entry.value,
            ),
        };
    final typeMap =
        nextCache[periodType] ?? <int, List<HabitPerformanceChartPoint>>{};
    typeMap[pageIndex] = points;
    nextCache[periodType] = typeMap;
    return s.copyWith(pageDataCache: nextCache);
  }

  HabitPerformanceBlocState _withHeaderStats(
    Habit habit,
    HabitPerformanceBlocState s,
  ) {
    final periodType = s.selectedPeriodType;
    final pageIndex = switch (periodType) {
      TimePeriodType.week => s.pageIndexForWeek,
      TimePeriodType.month => s.pageIndexForMonth,
      TimePeriodType.year => s.pageIndexForYear,
      TimePeriodType.day => 0,
    };
    final window = _windowForPage(periodType, pageIndex);
    final effectiveEnd = _effectiveEnd(window.end);

    final logs = habit.completionLogs.where((log) {
      if (log.isDeleted) return false;
      final local = log.logTime.toLocal();
      return local.isBetween(start: window.start, end: effectiveEnd);
    }).toList();

    final currentInterval = habit.getCurrentInterval();
    final total = currentInterval == null
        ? 0.0
        : _totalForLogs(
            logs: logs,
            goalUnitType: UnitService.getUnitTypeByUnitId(
              currentInterval.goalUnitId,
            ),
            goalUnitId: currentInterval.goalUnitId,
          );

    final days =
        effectiveEnd
            .getStartOfDay()
            .difference(window.start.getStartOfDay())
            .inDays +
        1;
    final avg = days > 0 ? total / days : 0.0;

    return s.copyWith(
      totalCompletions: total,
      averagePerDay: avg,
      periodLabel: _formatLabel(periodType, window.start, window.end),
    );
  }

  // Windowing

  ({DateTime start, DateTime end}) _windowForPage(
    TimePeriodType periodType,
    int pageIndex,
  ) {
    final today = MockableDate.localNow().getStartOfDay();
    switch (periodType) {
      case TimePeriodType.week:
        final endDay = DateTime(
          today.year,
          today.month,
          today.day - _daysPerWeekWindow * pageIndex,
        );
        final startDay = DateTime(
          endDay.year,
          endDay.month,
          endDay.day - (_daysPerWeekWindow - 1),
        );
        return (start: startDay.getStartOfDay(), end: endDay.getEndOfDay());
      case TimePeriodType.month:
        final endDay = DateTime(
          today.year,
          today.month,
          today.day - _daysPerMonthWindow * pageIndex,
        );
        final startDay = DateTime(
          endDay.year,
          endDay.month,
          endDay.day - (_daysPerMonthWindow - 1),
        );
        return (start: startDay.getStartOfDay(), end: endDay.getEndOfDay());
      case TimePeriodType.year:
        final endMonthAnchor = DateTime(
          today.year,
          today.month - _monthsPerYearWindow * pageIndex,
        );
        final startMonthAnchor = DateTime(
          endMonthAnchor.year,
          endMonthAnchor.month - (_monthsPerYearWindow - 1),
        );
        return (
          start: startMonthAnchor.getStartOfMonth(),
          end: endMonthAnchor.getEndOfMonth(),
        );
      case TimePeriodType.day:
        return (start: today, end: today);
    }
  }

  DateTime _effectiveEnd(DateTime end) {
    final today = MockableDate.localNow().getEndOfDay();
    return end.isAfter(today) ? today : end;
  }

  // Data point building (rolling windows - always full-length)

  List<HabitPerformanceChartPoint> _buildPageData(
    Habit habit,
    TimePeriodType periodType,
    int pageIndex,
  ) {
    final currentInterval = habit.getCurrentInterval();
    if (currentInterval == null) return [];

    final goalUnitType = UnitService.getUnitTypeByUnitId(
      currentInterval.goalUnitId,
    );
    final goalUnitId = currentInterval.goalUnitId;
    final window = _windowForPage(periodType, pageIndex);

    switch (periodType) {
      case TimePeriodType.week:
        return _buildDayBuckets(
          habit: habit,
          windowStart: window.start,
          bucketCount: _daysPerWeekWindow,
          goalUnitType: goalUnitType,
          goalUnitId: goalUnitId,
          labelByWeekday: true,
        );
      case TimePeriodType.month:
        return _buildDayBuckets(
          habit: habit,
          windowStart: window.start,
          bucketCount: _daysPerMonthWindow,
          goalUnitType: goalUnitType,
          goalUnitId: goalUnitId,
          labelByWeekday: false,
        );
      case TimePeriodType.year:
        return _buildMonthBuckets(
          habit: habit,
          windowStart: window.start,
          goalUnitType: goalUnitType,
          goalUnitId: goalUnitId,
        );
      case TimePeriodType.day:
        return [];
    }
  }

  List<HabitPerformanceChartPoint> _buildDayBuckets({
    required Habit habit,
    required DateTime windowStart,
    required int bucketCount,
    required UnitType goalUnitType,
    required String goalUnitId,
    required bool labelByWeekday,
  }) {
    final points = <HabitPerformanceChartPoint>[];
    for (var i = 0; i < bucketCount; i++) {
      final dayDate = DateTime(
        windowStart.year,
        windowStart.month,
        windowStart.day + i,
      );
      final logs = habit.completionLogs
          .where(
            (log) => !log.isDeleted && log.logTime.toLocal().isSameDay(dayDate),
          )
          .toList();
      final value = _totalForLogs(
        logs: logs,
        goalUnitType: goalUnitType,
        goalUnitId: goalUnitId,
      );
      points.add(
        HabitPerformanceChartPoint(
          index: i,
          value: value,
          label: labelByWeekday
              ? _dayShortName(dayDate.weekday)
              : dayDate.weekday == DateTime.monday ||
                    dayDate.weekday == DateTime.thursday
              ? dayDate.day.toString()
              : '',
          tooltipLabel: '${_dayFullName(dayDate.weekday)}, ${dayDate.day}. ',
        ),
      );
    }
    return points;
  }

  List<HabitPerformanceChartPoint> _buildMonthBuckets({
    required Habit habit,
    required DateTime windowStart,
    required UnitType goalUnitType,
    required String goalUnitId,
  }) {
    final points = <HabitPerformanceChartPoint>[];
    for (var i = 0; i < _monthsPerYearWindow; i++) {
      final monthDate = DateTime(windowStart.year, windowStart.month + i);
      final logs = habit.completionLogs.where((log) {
        if (log.isDeleted) return false;
        final local = log.logTime.toLocal();
        return local.year == monthDate.year && local.month == monthDate.month;
      }).toList();
      final value = _totalForLogs(
        logs: logs,
        goalUnitType: goalUnitType,
        goalUnitId: goalUnitId,
      );

      points.add(
        HabitPerformanceChartPoint(
          index: i,
          value: value,
          label: _monthShortName(monthDate.month).substring(0, 1),
          tooltipLabel: '${_monthFullName(monthDate.month)} ${monthDate.year}',
        ),
      );
    }
    return points;
  }

  double _allTimeMax(Habit habit, TimePeriodType periodType) {
    final result = _habitFacade.getHabitAllTimeMaxUseCase(
      GetHabitAllTimeMaxParams(habit: habit, periodType: periodType),
    );
    return switch (result) {
      Success(:final value) => value,
      Failure() => 1,
    };
  }

  double _totalForLogs({
    required List<HabitCompletionLog> logs,
    required UnitType goalUnitType,
    required String goalUnitId,
  }) {
    return HabitUnitConversionService.calculateTotalWithUnitConversion(
      goalUnitType: goalUnitType,
      goalUnitId: goalUnitId,
      logs: logs,
    );
  }

  // Labels

  String _formatLabel(
    TimePeriodType periodType,
    DateTime start,
    DateTime end,
  ) {
    switch (periodType) {
      case TimePeriodType.week:
      case TimePeriodType.month:
        final sameYear = start.year == end.year;
        final now = MockableDate.localNow();
        final includeYear = !sameYear || start.year != now.year;
        final startStr =
            '${start.day} ${_monthShortName(start.month)}'
            '${includeYear ? ' ${start.year}' : ''}';
        final endStr =
            '${end.day} ${_monthShortName(end.month)}'
            '${includeYear ? ' ${end.year}' : ''}';
        return '$startStr - $endStr';
      case TimePeriodType.year:
        return '${_monthShortName(start.month)} ${start.year} - '
            '${_monthShortName(end.month)} ${end.year}';
      case TimePeriodType.day:
        return '';
    }
  }

  static const _dayShortNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];
  static const _dayFullNames = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  static const _monthShortNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  static const _monthFullNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  String _dayShortName(int weekday) => _dayShortNames[weekday - 1];
  String _dayFullName(int weekday) => _dayFullNames[weekday - 1];
  String _monthShortName(int month) => _monthShortNames[month - 1];
  String _monthFullName(int month) => _monthFullNames[month - 1];
}
