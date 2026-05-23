import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/habits/domain/repository/in_memory_custom_habit_repository.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';

@LazySingleton(as: InMemoryCustomHabitRepository)
class InMemoryCustomHabitRepositoryImpl
    implements InMemoryCustomHabitRepository {
  static const Duration cacheValidityDuration = Duration(minutes: 10);

  final BehaviorSubject<Map<String, CustomPremadeHabitDto>> _habitsCache =
      BehaviorSubject<Map<String, CustomPremadeHabitDto>>.seeded({});

  final BehaviorSubject<Map<String, CustomPremadeHabitUnitDto>> _unitsCache =
      BehaviorSubject<Map<String, CustomPremadeHabitUnitDto>>.seeded({});

  final BehaviorSubject<Map<String, CustomPremadeHabitIntervalDto>>
  _intervalsCache =
      BehaviorSubject<Map<String, CustomPremadeHabitIntervalDto>>.seeded({});

  DateTime? _lastFetchTime;

  @override
  Stream<Map<String, CustomPremadeHabitDto>> get habitsStream =>
      _habitsCache.stream;

  @override
  Map<String, CustomPremadeHabitDto> get habits => _habitsCache.value;

  @override
  Map<String, CustomPremadeHabitUnitDto> get units => _unitsCache.value;

  @override
  Map<String, CustomPremadeHabitIntervalDto> get intervals =>
      _intervalsCache.value;

  @override
  bool get isCacheValid {
    if (_lastFetchTime == null) return false;
    return DateTime.now().difference(_lastFetchTime!) < cacheValidityDuration;
  }

  @override
  bool get isEmpty => _habitsCache.value.isEmpty;

  @override
  CustomPremadeHabitDto? getHabitById(String id) => _habitsCache.value[id];

  @override
  CustomPremadeHabitUnitDto? getUnitById(String id) => _unitsCache.value[id];

  @override
  CustomPremadeHabitIntervalDto? getIntervalById(String id) =>
      _intervalsCache.value[id];

  @override
  void updateCache(List<CustomPremadeHabitDto> habits) {
    final habitsMap = <String, CustomPremadeHabitDto>{};
    final unitsMap = <String, CustomPremadeHabitUnitDto>{};
    final intervalsMap = <String, CustomPremadeHabitIntervalDto>{};

    for (final habit in habits) {
      habitsMap[habit.id] = habit;
      unitsMap[habit.unit.id] = habit.unit;
      intervalsMap[habit.interval.id] = habit.interval;
    }

    _habitsCache.add(habitsMap);
    _unitsCache.add(unitsMap);
    _intervalsCache.add(intervalsMap);
    _lastFetchTime = DateTime.now();
  }

  @override
  void clear() {
    _habitsCache.add({});
    _unitsCache.add({});
    _intervalsCache.add({});
    _lastFetchTime = null;
  }

  @override
  void dispose() {
    _habitsCache.close();
    _unitsCache.close();
    _intervalsCache.close();
  }
}
