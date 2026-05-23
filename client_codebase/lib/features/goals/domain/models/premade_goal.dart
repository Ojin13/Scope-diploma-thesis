import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope/features/goals/domain/models/premade_infocard.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_goal.freezed.dart';

@freezed
abstract class PremadeGoal with _$PremadeGoal implements BaseModel {
  factory PremadeGoal({
    required String id,
    required String name,
    required String description,
    required int difficulty,

    required TimePeriodType timePeriodType,
    required GoalCategoryType categoryType,
    required bool allowUnorderedCompletion,
    required bool isDeleted,
    @Default(0) int numberOfUsers,
    String? bannerFilename,
    String? imagePath,
    PremadeGoal? parentPremadeGoal,
    @Default([]) List<PremadeGoal> subGoals,
    @Default([]) List<PremadeTask> connectedTasks,
    @Default([]) List<PremadeInfocard> connectedInfocards,
    @Default([]) List<PremadeGoalGuidedJournal> connectedGuidedJournals,
    @Default([]) List<PremadeHabit> connectedHabits,
    @Default(false) bool isContainer,
    @Default(0) int timePeriodOffset,
    @Default(0) int sortOrder,
    String? premadeDungeonId,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeGoal;
  PremadeGoal._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory PremadeGoal.empty(String id) {
    return PremadeGoal(
      id: id,
      name: '',
      description: '',
      difficulty: 1,

      timePeriodType: TimePeriodType.month,
      categoryType: GoalCategoryType.fitness,
      allowUnorderedCompletion: false,
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}

extension PremadeGoalTaskCount on PremadeGoal {
  int get totalTaskCount {
    var count = 0;
    for (final task in connectedTasks) {
      count += 1 + _countSubTasks(task);
    }
    return count;
  }

  int _countSubTasks(PremadeTask task) {
    var count = 0;
    for (final subTask in task.subTasks) {
      count += 1 + _countSubTasks(subTask);
    }
    return count;
  }

  int get totalSubGoalCount {
    var count = subGoals.length;
    for (final subGoal in subGoals) {
      count += subGoal.totalSubGoalCount;
    }
    return count;
  }

  // dedupes habits that show up under multiple sub-goals
  int get totalHabitCount {
    final seenIds = <String>{};
    _collectUniqueHabitIds(this, seenIds);
    return seenIds.length;
  }

  void _collectUniqueHabitIds(PremadeGoal goal, Set<String> seenIds) {
    for (final habit in goal.connectedHabits) {
      seenIds.add(habit.id);
    }
    for (final subGoal in goal.subGoals) {
      _collectUniqueHabitIds(subGoal, seenIds);
    }
  }

  int get totalInfocardCount {
    var count = connectedInfocards.length;
    for (final subGoal in subGoals) {
      count += subGoal.totalInfocardCount;
    }
    return count;
  }

  int get hierarchicalTotalTaskCount {
    var count = totalTaskCount;
    for (final subGoal in subGoals) {
      count += subGoal.hierarchicalTotalTaskCount;
    }
    return count;
  }

  int get totalGuidedJournalCount {
    var count = connectedGuidedJournals.length;
    for (final subGoal in subGoals) {
      count += subGoal.totalGuidedJournalCount;
    }
    return count;
  }

  // sub-goals can share a dungeon, so dedupe by id
  int get totalDungeonCount {
    final seenIds = <String>{};
    _collectUniqueDungeonIds(this, seenIds);
    return seenIds.length;
  }

  void _collectUniqueDungeonIds(PremadeGoal goal, Set<String> seenIds) {
    if (goal.premadeDungeonId != null) {
      seenIds.add(goal.premadeDungeonId!);
    }
    for (final subGoal in goal.subGoals) {
      _collectUniqueDungeonIds(subGoal, seenIds);
    }
  }

  // sub-month durations return 0
  int get durationInMonths {
    final int count;
    final TimePeriodType periodType;

    if (isContainer && subGoals.isNotEmpty) {
      count = subGoals.length;
      periodType = subGoals.first.timePeriodType;
    } else {
      count = 1;
      periodType = timePeriodType;
    }

    return switch (periodType) {
      TimePeriodType.day => 0,
      TimePeriodType.week => 0,
      TimePeriodType.month => count,
      TimePeriodType.year => count * 12,
    };
  }
}
