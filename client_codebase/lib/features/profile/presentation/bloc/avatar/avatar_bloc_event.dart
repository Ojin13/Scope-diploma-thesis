part of 'avatar_bloc.dart';

@freezed
sealed class AvatarBlocEvent with _$AvatarBlocEvent {
  const factory AvatarBlocEvent.watchAvatar({required String userId}) =
      _WatchAvatarEvent;
}
