import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

part 'milestone_slot.freezed.dart';

@freezed
abstract class MilestoneSlot with _$MilestoneSlot {
  factory MilestoneSlot({
    required String defaultName,
    required TimePeriodType periodType,
    required DateTime periodStart,
    // null for weekly goals, no grouping needed
    String? parentPeriodLabel,
    // empty means fall back to defaultName on submit
    @Default('') String customName,
    @Default('') String description,
    @Default(false) bool isRemoved,
  }) = _MilestoneSlot;
}
