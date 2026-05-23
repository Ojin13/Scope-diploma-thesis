import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/time_periods/time_period_dto.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

class TimePeriodMapper {
  static Future<TimePeriod> toDomain(
    TimePeriodsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<TimePeriodsTableData> toEntity(
    TimePeriod domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static TimePeriod fromDto(TimePeriodDto dto) {
    return dto.toDomain();
  }

  static TimePeriodDto toDto(TimePeriod domain, {required bool isDeleted}) {
    return domain.toDto();
  }
}

extension TimePeriodsTableDataX on TimePeriodsTableData {
  TimePeriod toDomain() {
    return TimePeriod(
      id: id,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      timePeriodType: timePeriodType,
      timeValue: timeValue,
      isDeleted: isDeleted,
    );
  }
}

extension TimePeriodX on TimePeriod {
  // Time periods are global, no user ownership.
  TimePeriodsTableData toEntity({bool needsSync = true}) {
    return TimePeriodsTableData(
      id: id,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      needsSync: needsSync,
      isDeleted: isDeleted,
      timeValue: timeValue,
      timePeriodType: timePeriodType,
    );
  }

  TimePeriodDto toDto() {
    return TimePeriodDto(
      id: id,
      // User-facing calendar value, outbound as UTC.
      timeValue: timeValue.toUtc(),
      timePeriodType: timePeriodType,
      createdAt: createdAt.toUtc(),
      updatedAt: updatedAtUtc.toUtc(),
      isDeleted: isDeleted,
    );
  }
}

extension TimePeriodDtoX on TimePeriodDto {
  TimePeriod toDomain() {
    return TimePeriod(
      id: id,
      timePeriodType: timePeriodType,
      // User-facing calendar value, inbound to local.
      timeValue: timeValue.toLocal(),
      isDeleted: isDeleted,
      createdAt: createdAt.toLocal(),
      updatedAtUtc: updatedAt.toUtc(),
    );
  }
}
