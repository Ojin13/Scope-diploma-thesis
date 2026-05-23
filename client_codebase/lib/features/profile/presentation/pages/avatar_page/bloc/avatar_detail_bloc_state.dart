part of 'avatar_detail_bloc.dart';

enum AvatarDetailBlocStatus { loading, loaded, error }

@freezed
sealed class AvatarDetailBlocState with _$AvatarDetailBlocState {
  const factory AvatarDetailBlocState({
    @Default(AvatarDetailBlocStatus.loading) AvatarDetailBlocStatus blocStatus,
    AppUser? user,
    @Default(1) int level,
    @Default(0) int pendingArmor,
    @Default(0) int pendingStrength,
    @Default(0) int pendingIntelligence,
    @Default(0) int pendingSpeed,
    @Default(0) int pendingLuck,
    @Default(0) int pendingVitality,
  }) = _AvatarDetailBlocState;
}
