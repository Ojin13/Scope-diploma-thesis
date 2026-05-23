import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';

// in-memory only cache for user-published premade habits
// entries get persisted locally only when a user clones one
abstract class InMemoryCustomHabitRepository {
  bool get isCacheValid;

  bool get isEmpty;

  Stream<Map<String, CustomPremadeHabitDto>> get habitsStream;

  Map<String, CustomPremadeHabitDto> get habits;

  Map<String, CustomPremadeHabitUnitDto> get units;

  Map<String, CustomPremadeHabitIntervalDto> get intervals;

  CustomPremadeHabitDto? getHabitById(String id);

  CustomPremadeHabitUnitDto? getUnitById(String id);

  CustomPremadeHabitIntervalDto? getIntervalById(String id);

  void updateCache(List<CustomPremadeHabitDto> habits);

  void clear();

  void dispose();
}
