import 'package:scope/features/goals/domain/models/milestone_slot.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/time_span_generator.dart';

class GoalMilestoneService {
  static DateTime computeDeadline(
    DateTime startDate,
    int durationCount,
    TimePeriodType periodType,
  ) {
    switch (periodType) {
      case TimePeriodType.week:
        final lastWeekStart = startDate.add(
          Duration(days: (durationCount - 1) * 7),
        );
        return lastWeekStart.getEndOfWeek();
      case TimePeriodType.month:
        final lastMonth = DateTime(
          startDate.year,
          startDate.month + durationCount - 1,
        );
        return lastMonth.getEndOfMonth();
      case TimePeriodType.year:
        return DateTime(startDate.year + durationCount - 1, 12, 31);
      case TimePeriodType.day:
        return startDate.add(Duration(days: durationCount - 1)).getEndOfDay();
    }
  }

  static List<MilestoneSlot> generateMilestoneSlots(
    DateTime startDate,
    DateTime deadline,
    int durationCount,
    TimePeriodType periodType,
  ) {
    switch (periodType) {
      case TimePeriodType.week:
        return _generateWeeklyMilestones(startDate, deadline);
      case TimePeriodType.month:
        if (durationCount == 1) {
          return _generateWeeklyMilestonesForSingleMonth(startDate);
        }
        return _generateMonthlyMilestones(startDate, durationCount);
      case TimePeriodType.year:
        if (durationCount == 1) {
          return _generateQuarterlyMilestonesForSingleYear(startDate);
        }
        return _generateYearlyMilestones(startDate, durationCount);
      case TimePeriodType.day:
        return [];
    }
  }

  static List<MilestoneSlot> _generateWeeklyMilestones(
    DateTime startDate,
    DateTime deadline,
  ) {
    final weeks = TimeSpanGenerator.generateWeeksInRange(startDate, deadline);
    return weeks.asMap().entries.map((entry) {
      final weekNumber = entry.key + 1;
      final weekStart = entry.value;
      return MilestoneSlot(
        defaultName: 'Week $weekNumber: ${weekStart.getReadableWeekRange()}',
        periodType: TimePeriodType.week,
        periodStart: weekStart,
        isRemoved: entry.key > 0,
      );
    }).toList();
  }

  static List<MilestoneSlot> _generateWeeklyMilestonesForSingleMonth(
    DateTime monthStart,
  ) {
    final monthEnd = monthStart.getEndOfMonth();
    final weeks = TimeSpanGenerator.generateWeeksInRange(monthStart, monthEnd);
    return weeks.asMap().entries.map((entry) {
      final weekNumber = entry.key + 1;
      final weekStart = entry.value;
      return MilestoneSlot(
        defaultName: 'Week $weekNumber: ${weekStart.getReadableWeekRange()}',
        periodType: TimePeriodType.week,
        periodStart: weekStart,
        isRemoved: entry.key > 0,
      );
    }).toList();
  }

  static List<MilestoneSlot> _generateMonthlyMilestones(
    DateTime startDate,
    int monthCount,
  ) {
    return List.generate(monthCount, (offset) {
      final monthStart = DateTime(
        startDate.year,
        startDate.month + offset,
      );
      return MilestoneSlot(
        defaultName: '${monthStart.getMonthName()} ${monthStart.year}',
        periodType: TimePeriodType.month,
        periodStart: monthStart,
        isRemoved: offset > 0,
      );
    });
  }

  static List<MilestoneSlot> _generateQuarterlyMilestonesForSingleYear(
    DateTime yearStart,
  ) {
    const quarterStartMonths = [1, 4, 7, 10];
    return quarterStartMonths.asMap().entries.map((entry) {
      final quarterStart = DateTime(yearStart.year, entry.value);
      return MilestoneSlot(
        defaultName: '${quarterStart.getMonthName()} ${quarterStart.year}',
        periodType: TimePeriodType.month,
        periodStart: quarterStart,
        isRemoved: entry.key > 0,
      );
    }).toList();
  }

  static List<MilestoneSlot> _generateYearlyMilestones(
    DateTime startDate,
    int yearCount,
  ) {
    return List.generate(yearCount, (offset) {
      final year = startDate.year + offset;
      final yearStart = DateTime(year);
      return MilestoneSlot(
        defaultName: '$year',
        periodType: TimePeriodType.year,
        periodStart: yearStart,
        isRemoved: offset > 0,
      );
    });
  }
}
