part of 'habit_modification_bloc.dart';

@freezed
sealed class HabitModificationBlocEvent with _$HabitModificationBlocEvent {
  const factory HabitModificationBlocEvent.deleteHabit(Habit habit) =
      _DeleteHabitEvent;
  const factory HabitModificationBlocEvent.resetHabit(Habit habit) =
      _ResetHabitEvent;
  const factory HabitModificationBlocEvent.unlinkPremadeHabit(Habit habit) =
      _UnlinkPremadeHabitEvent;
  const factory HabitModificationBlocEvent.loadHabits({
    String? existingHabitId,
    String? premadeHabitIdToUpdate,
  }) = _LoadHabitsEvent;
  const factory HabitModificationBlocEvent.selectBannerImage({
    required Uint8List imageData,
    required String contentType,
  }) = _SelectBannerImageEvent;
  const factory HabitModificationBlocEvent.uploadBannerImage({
    required String premadeHabitId,
  }) = _UploadBannerImageEvent;
}
