import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_design/colors/app_colors.dart';

extension DifficultyDisplayX on int {
  String get difficultyLabel => switch (this) {
    1 => 'Easy',
    2 => 'Medium',
    3 => 'Hard',
    4 => 'Hardcore',
    _ => 'Unknown',
  };

  AppColorType get difficultyColor => switch (this) {
    3 => AppColorType.ternary,
    4 => AppColorType.error,
    _ => AppColorType.primary,
  };
}

extension TaskPriorityDisplayX on TaskPriorityType {
  AppColorType get priorityColor => switch (this) {
    TaskPriorityType.low => AppColorType.primary,
    TaskPriorityType.normal => AppColorType.primary,
    TaskPriorityType.high => AppColorType.ternary,
    TaskPriorityType.critical => AppColorType.error,
  };
}
