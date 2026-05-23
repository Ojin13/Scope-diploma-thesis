import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit_completion_log.freezed.dart';

@freezed
abstract class HabitCompletionLog
    with _$HabitCompletionLog
    implements BaseModel {
  factory HabitCompletionLog({
    required String id,
    required String habitId,
    required String unitId,
    required String intervalId,
    required double logValue,
    required int gainedExperience,
    required int logPrice,
    required bool isDeleted,
    @Default(false) bool wonTimerBattle,
    int? gainedStrength,
    int? gainedIntelligence,
    int? gainedSocial,
    int? gainedVitality,
    int? gainedClarity,
    int? gainedCharisma,
    int? gainedWillpower,
    String? logNote,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
    DateTime? logTime,
  }) = _HabitCompletionLog;
  // Provide default values for dynamic fields
  HabitCompletionLog._({
    DateTime? createdAt,
    DateTime? updatedAtUtc,
    DateTime? logTime,
  }) : createdAt = createdAt ?? MockableDate.localNow(),
       updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow(),
       logTime = logTime ?? MockableDate.localNow();

  factory HabitCompletionLog.empty(String id) {
    return HabitCompletionLog(
      id: id,
      habitId: '',
      unitId: '',
      intervalId: '',
      logValue: 0,
      gainedExperience: 0,
      logPrice: 0,
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;

  @override
  final DateTime logTime;
}
