part of 'habit_modification_bloc.dart';

enum HabitModificationBlocStatus { initial, loading, success, error }

@freezed
sealed class HabitModificationBlocState with _$HabitModificationBlocState {
  const factory HabitModificationBlocState({
    @Default(HabitModificationBlocStatus.initial)
    HabitModificationBlocStatus blocStatus,
    Habit? existingHabit,
    PremadeHabit? connectedPremadeHabit,
    Uint8List? selectedBannerImageData,
    String? selectedBannerImageContentType,
    @Default(false) bool isUploadingBanner,
  }) = _HabitModificationBlocState;
}
