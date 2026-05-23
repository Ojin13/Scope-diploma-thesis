part of 'profile_bloc.dart';

@freezed
sealed class ProfileBlocEvent with _$ProfileBlocEvent {
  const factory ProfileBlocEvent.uploadImage({
    required Uint8List imageData,
    required String contentType,
  }) = _UploadImageEvent;

  const factory ProfileBlocEvent.watchStats() = _WatchStatsEvent;

  const factory ProfileBlocEvent.watchUserLevel() = _WatchUserLevelEvent;

  const factory ProfileBlocEvent.updateUsername({
    required String username,
  }) = _UpdateUsernameEvent;
}
