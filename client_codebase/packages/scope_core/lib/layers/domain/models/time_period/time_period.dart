import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'time_period.freezed.dart';

@freezed
abstract class TimePeriod with _$TimePeriod implements BaseModel {
  factory TimePeriod({
    required String id,
    required TimePeriodType timePeriodType,
    required DateTime timeValue,
    required bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _TimePeriod;
  TimePeriod._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory TimePeriod.empty(String id) {
    return TimePeriod(
      id: id,
      timePeriodType: TimePeriodType.day,
      timeValue: MockableDate.localNow(),
      isDeleted: false,
    );
  }

  // In-memory only. No DB row, no user id. Use for UI and navigation.
  factory TimePeriod.temporary({
    required TimePeriodType timePeriodType,
    required DateTime timeValue,
  }) {
    return TimePeriod(
      id: '',
      timePeriodType: timePeriodType,
      timeValue: timeValue,
      isDeleted: false,
    );
  }

  factory TimePeriod.fromRouteParams({
    required String periodType,
    required String periodStart,
  }) {
    final type = TimePeriodType.values.byName(periodType);
    final parsed = DateTime.parse(periodStart);
    return TimePeriod.temporary(
      timePeriodType: type,
      timeValue: parsed.getStartOfTimePeriod(type),
    );
  }

  // Deterministic id. Time periods are global (shared across all users).
  // Format: time_period_{type}_{dd-mm-yyyy}.
  static String generateId({
    required TimePeriodType timePeriodType,
    required DateTime timeValue,
  }) {
    final day = timeValue.day.toString().padLeft(2, '0');
    final month = timeValue.month.toString().padLeft(2, '0');
    final year = timeValue.year.toString();
    final formattedDate = '$day-$month-$year';

    final typeName = timePeriodType.name;

    return 'time_period_${typeName}_$formattedDate';
  }

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
