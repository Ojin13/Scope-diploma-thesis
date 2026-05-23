import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_projections_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit_completion_projection.freezed.dart';

@freezed
abstract class HabitCompletionProjection
    with _$HabitCompletionProjection
    implements BaseModel {
  factory HabitCompletionProjection({
    required String id,
    required int projectionValue,
    required String projectionDescription,
    required ProjectionTimePeriod timePeriod,
    required ProjectionVariant variant,
    required HabitUnit habitUnit,
    required String premadeHabitId,
    required bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _HabitCompletionProjection;
  // Provide default values for dynamic fields
  HabitCompletionProjection._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory HabitCompletionProjection.empty(String id) {
    return HabitCompletionProjection(
      id: id,
      projectionValue: 0,
      projectionDescription: '',
      timePeriod: ProjectionTimePeriod.month,
      variant: ProjectionVariant.ideal,
      habitUnit: HabitUnit.empty(''),
      premadeHabitId: '',
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
