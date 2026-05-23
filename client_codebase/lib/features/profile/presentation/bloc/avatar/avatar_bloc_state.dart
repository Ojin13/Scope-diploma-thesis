part of 'avatar_bloc.dart';

enum AvatarStatus { initial, loading, loaded, error }

@freezed
sealed class AvatarBlocState with _$AvatarBlocState {
  const factory AvatarBlocState({
    @Default(AvatarStatus.initial) AvatarStatus status,
    ImageData? data,
  }) = _AvatarBlocState;
}
