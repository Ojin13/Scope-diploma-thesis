import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

// day and year periods have no variant, that's the guard
enum RetrospectionContext {
  week,
  month,
  rootSummary;

  static RetrospectionContext? fromPeriodType(TimePeriodType type) {
    switch (type) {
      case TimePeriodType.week:
        return RetrospectionContext.week;
      case TimePeriodType.month:
        return RetrospectionContext.month;
      case TimePeriodType.year:
      case TimePeriodType.day:
        return null;
    }
  }

  String get notificationTitle {
    switch (this) {
      case RetrospectionContext.week:
        return 'Weekly Reflection';
      case RetrospectionContext.month:
        return 'Monthly Reflection';
      case RetrospectionContext.rootSummary:
        return 'Goal Reflection';
    }
  }

  String notificationBody(String goalName) {
    switch (this) {
      case RetrospectionContext.week:
        return 'Take a moment to reflect on this week toward "$goalName".';
      case RetrospectionContext.month:
        return 'Reflect on this month of progress on "$goalName".';
      case RetrospectionContext.rootSummary:
        return 'Reflect on your overall progress toward "$goalName".';
    }
  }

  static String consolidatedTitle(Set<RetrospectionContext> contexts) {
    if (contexts.length == 1) {
      switch (contexts.first) {
        case RetrospectionContext.week:
          return 'Weekly Reflections';
        case RetrospectionContext.month:
          return 'Monthly Reflections';
        case RetrospectionContext.rootSummary:
          return 'Goal Reflections';
      }
    }
    return 'Time to Reflect';
  }

  static String consolidatedBody(Set<RetrospectionContext> contexts) {
    if (contexts.length == 1) {
      switch (contexts.first) {
        case RetrospectionContext.week:
          return 'Multiple weekly reflections are due. '
              'Take a moment to review your progress.';
        case RetrospectionContext.month:
          return 'Multiple monthly reflections are due. '
              'Take a moment to review your progress.';
        case RetrospectionContext.rootSummary:
          return 'Multiple goal reflections are due. '
              'Take a moment to review your progress.';
      }
    }
    return 'Multiple goal reflections are due. '
        'Take a moment to review your progress.';
  }
}
