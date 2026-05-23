part of 'habit_categories_bloc.dart';

@freezed
sealed class HabitCategoriesBlocEvent with _$HabitCategoriesBlocEvent {
  const factory HabitCategoriesBlocEvent.watchCategories() =
      _WatchHabitCategoriesEvent;
}
