part of 'habit_publish_bloc.dart';

@freezed
sealed class HabitPublishBlocEvent with _$HabitPublishBlocEvent {
  const factory HabitPublishBlocEvent.selectImage({
    required Uint8List imageData,
    required String contentType,
  }) = _SelectImageEvent;

  const factory HabitPublishBlocEvent.publishHabit({required Habit habit}) =
      _PublishHabitEvent;
}
