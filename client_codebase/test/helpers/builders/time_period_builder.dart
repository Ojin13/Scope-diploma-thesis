import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

class TimePeriodBuilder {
  String _id = 'test-time-period-id';
  TimePeriodType _timePeriodType = TimePeriodType.day;
  DateTime _timeValue = DateTime(2025, 6, 15);
  bool _isDeleted = false;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  TimePeriodBuilder withId(String id) {
    _id = id;
    return this;
  }

  TimePeriodBuilder withType(TimePeriodType type) {
    _timePeriodType = type;
    return this;
  }

  TimePeriodBuilder withTimeValue(DateTime value) {
    _timeValue = value;
    return this;
  }

  TimePeriodBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  TimePeriodBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  TimePeriodBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  TimePeriod build() => TimePeriod(
    id: _id,
    timePeriodType: _timePeriodType,
    timeValue: _timeValue,
    isDeleted: _isDeleted,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
