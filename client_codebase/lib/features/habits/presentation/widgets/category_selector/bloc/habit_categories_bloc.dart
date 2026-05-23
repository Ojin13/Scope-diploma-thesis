import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';

part 'habit_categories_bloc.freezed.dart';
part 'habit_categories_bloc_event.dart';

@injectable
class HabitCategoriesBloc
    extends Bloc<HabitCategoriesBlocEvent, List<HabitCategoryType>> {
  HabitCategoriesBloc() : super(HabitCategoryType.values) {
    on<HabitCategoriesBlocEvent>(_onEvent);
  }

  Future<void> _onEvent(
    HabitCategoriesBlocEvent event,
    Emitter<List<HabitCategoryType>> emit,
  ) async {
    // Categories are now a simple enum, no need to fetch from repository.
    // The initial state already contains all values.
  }
}
