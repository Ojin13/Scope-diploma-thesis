part of 'avatar_detail_bloc.dart';

@freezed
sealed class AvatarDetailBlocEvent with _$AvatarDetailBlocEvent {
  const factory AvatarDetailBlocEvent.watchAvatar() = _WatchAvatarEvent;

  const factory AvatarDetailBlocEvent.modifyStat(
    IdentityAttributes statType,
    int delta,
  ) = _ModifyStatEvent;

  const factory AvatarDetailBlocEvent.applyStats() = _ApplyStatsEvent;
}
