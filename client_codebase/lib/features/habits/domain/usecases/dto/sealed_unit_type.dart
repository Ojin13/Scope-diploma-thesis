import 'package:scope/features/habits/domain/models/habit_unit.dart';

sealed class HabitUnitChoice {
  const HabitUnitChoice();
}

class ExistingHabitUnit extends HabitUnitChoice {
  const ExistingHabitUnit(this.unit);
  final HabitUnit unit;
}

class CustomHabitUnit extends HabitUnitChoice {
  const CustomHabitUnit(this.name);
  final String name;
}
