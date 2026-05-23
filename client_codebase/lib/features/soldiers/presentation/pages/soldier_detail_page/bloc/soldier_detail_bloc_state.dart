part of 'soldier_detail_bloc.dart';

enum SoldierDetailBlocStatus { loading, loaded, error }

@freezed
sealed class SoldierDetailBlocState with _$SoldierDetailBlocState {
  const factory SoldierDetailBlocState({
    @Default(SoldierDetailBlocStatus.loading)
    SoldierDetailBlocStatus blocStatus,
    Soldier? soldier,
    Habit? habit,
    // unsaved allocations
    @Default(0) int pendingArmor,
    @Default(0) int pendingStrength,
    @Default(0) int pendingIntelligence,
    @Default(0) int pendingSpeed,
    @Default(0) int pendingLuck,
    @Default(0) int pendingVitality,
    StatAllocationProjectionResult? projection,
  }) = _SoldierDetailBlocState;
}
