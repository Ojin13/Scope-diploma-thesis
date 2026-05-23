part of 'profile_bloc.dart';

@freezed
abstract class ProfileBlocState with _$ProfileBlocState {
  const factory ProfileBlocState({
    @Default(false) bool isUploadingImage,
    @Default(false) bool isLoadingRealLifeStats,
    @Default(true) bool isLoadingUserLevel,
    RealLifeStats? realLifeStats,
    UserLevel? userLevel,
  }) = _ProfileBlocState;
}
