part of 'habit_publish_bloc.dart';

enum HabitPublishBlocStatus { initial, loading, success, error }

@freezed
sealed class HabitPublishBlocState with _$HabitPublishBlocState {
  const factory HabitPublishBlocState({
    @Default(HabitPublishBlocStatus.initial) HabitPublishBlocStatus blocStatus,
    String? premadeHabitId,
    String? errorMessage,
    Uint8List? selectedImageData,
    String? selectedImageContentType,
  }) = _HabitPublishBlocState;
}
