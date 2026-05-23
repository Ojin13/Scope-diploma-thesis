import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

part 'time_period_dto.freezed.dart';
part 'time_period_dto.g.dart';

@freezed
abstract class TimePeriodDto with _$TimePeriodDto {
  const factory TimePeriodDto({
    required String id,
    required DateTime timeValue,
    required TimePeriodType timePeriodType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _TimePeriodDto;

  factory TimePeriodDto.fromJson(Map<String, Object?> json) =>
      _$TimePeriodDtoFromJson(json);
}
