part of 'soldier_detail_bloc.dart';

@freezed
sealed class SoldierDetailBlocEvent with _$SoldierDetailBlocEvent {
  // soldier data rides on the habit, so we watch the habit stream
  const factory SoldierDetailBlocEvent.watchSoldier(String habitId) =
      _WatchSoldierEvent;

  const factory SoldierDetailBlocEvent.updateSoldier(SoldierUpdateDto dto) =
      _UpdateSoldierEvent;

  // delta is +1 or -1
  const factory SoldierDetailBlocEvent.modifyStat(
    StatType statType,
    int delta,
  ) = _ModifyStatEvent;

  const factory SoldierDetailBlocEvent.applyStats() = _ApplyStatsEvent;
}
