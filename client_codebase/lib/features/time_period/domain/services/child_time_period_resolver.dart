import 'package:scope/features/time_period/domain/services/resolved_time_period.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/scope_core.dart';

Future<Result<ResolvedTimePeriod>> resolveChildTimePeriod({
  required TimePeriodType childPeriodType,
  required int childOffset,
  required String entityName,
  required TimePeriod parentTimePeriod,
  required TimePeriodType parentTimePeriodType,
  required DateTime anchor,
  required TimePeriodRepository timePeriodRepository,
}) async {
  // same type and no offset, just reuse the parent
  if (childPeriodType == parentTimePeriodType && childOffset == 0) {
    return Success(
      ResolvedTimePeriod(
        timePeriod: parentTimePeriod,
        childAnchor: anchor,
      ),
    );
  }

  final resolvedDate = _resolveDate(
    anchor: anchor,
    parentPeriodType: parentTimePeriodType,
    childPeriodType: childPeriodType,
    childOffset: childOffset,
  );

  switch (resolvedDate) {
    case Failure(:final message):
      return Failure(
        'Invalid time period config for "$entityName": $message',
      );
    case Success(:final value):
      final normalizedDate = value.getStartOfTimePeriod(childPeriodType);
      final timePeriodResult = await timePeriodRepository
          .handleTimePeriodInitialization(
            timePeriodType: childPeriodType,
            timePeriodValue: normalizedDate,
          );

      switch (timePeriodResult) {
        case Failure():
          return Failure(
            'Failed to initialize time period for "$entityName"',
          );
        case Success(:final value):
          return Success(
            ResolvedTimePeriod(
              timePeriod: value,
              childAnchor: resolvedDate.getValue()!,
            ),
          );
      }
  }
}

// spilling past the parent boundary is on purpose, eg a monthly goal
// on Jan 29 with week offset 2 gives Feb 12
Result<DateTime> _resolveDate({
  required DateTime anchor,
  required TimePeriodType parentPeriodType,
  required TimePeriodType childPeriodType,
  required int childOffset,
}) {
  if (childOffset < 0) {
    return Failure('Offset must be non-negative, got $childOffset');
  }

  if (childPeriodType.isLargerThan(parentPeriodType)) {
    return Failure(
      'Child period type ${childPeriodType.name} is larger than '
      'parent period type ${parentPeriodType.name}',
    );
  }

  if (childOffset == 0 && childPeriodType == parentPeriodType) {
    return Success(anchor);
  }

  return Success(anchor.advanceBy(childPeriodType, childOffset));
}

// test-only entry to the pure date logic
Result<DateTime> resolveTimePeriodDate({
  required DateTime anchor,
  required TimePeriodType parentPeriodType,
  required TimePeriodType childPeriodType,
  required int childOffset,
}) {
  return _resolveDate(
    anchor: anchor,
    parentPeriodType: parentPeriodType,
    childPeriodType: childPeriodType,
    childOffset: childOffset,
  );
}
