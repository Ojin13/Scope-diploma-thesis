import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/goals/domain/models/goal_guided_journal_status.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_search.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/journal/domain/services/retrospection_availability_service.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/uuid_util.dart';

part 'goal.freezed.dart';

@freezed
abstract class Goal with _$Goal implements BaseModel {
  factory Goal({
    required String id,
    required String name,
    required String description,
    required TimePeriod timePeriod,
    required bool isCompleted,
    required bool isDeleted,
    required DateTime started,
    required bool allowUnorderedCompletion,
    GoalCategoryType? categoryType,
    @Default(false) bool isContainer,
    @Default(false) bool isRootParent,
    String? motivation,
    String? desiredOutcome,
    @Default(false) bool weeklyRetrospectionEnabled,
    @Default(false) bool monthlyRetrospectionEnabled,
    int? reflectionReminderMinuteOfDay,
    String? premadeGoalId,
    DateTime? deadline,
    String? imagePath,
    Goal? parentGoal,
    @Default([]) List<Goal> subGoals,
    @Default([]) List<Task> connectedTasks,
    @Default([]) List<Infocard> connectedInfocards,
    @Default([]) List<Habit> connectedHabits,
    @Default([]) List<GoalGuidedJournalStatus> connectedGuidedJournals,
    @Default(0) int sortOrder,
    String? premadeDungeonId,
    String? dungeonName,
    @Default(false) bool dungeonCleared,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _Goal;

  Goal._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory Goal.empty(String id) {
    return Goal(
      id: id,
      name: '',
      description: '',
      timePeriod: TimePeriod.empty(''),
      isCompleted: false,
      isDeleted: false,
      started: MockableDate.localNow(),
      allowUnorderedCompletion: false,
    );
  }

  // custom sub-goal defaults only, premade sub-goals use the main constructor.
  // reflection fields are intentionally omitted, the root owns those settings.
  factory Goal.subGoal({
    required String parentGoalId,
    required TimePeriod timePeriod,
    required DateTime started,
    DateTime? deadline,
    String? id,
    String name = '',
    String description = '',
    bool isContainer = false,
    GoalCategoryType? categoryType,
    int sortOrder = 0,
  }) {
    return Goal(
      id: id ?? createUuid(),
      name: name,
      description: description,
      timePeriod: timePeriod,
      isCompleted: false,
      isDeleted: false,
      started: started,
      deadline: deadline,
      allowUnorderedCompletion: true,
      isContainer: isContainer,
      categoryType: categoryType,
      sortOrder: sortOrder,
      parentGoal: Goal.empty(parentGoalId),
      createdAt: MockableDate.localNow(),
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}

extension GoalAccessibility on Goal {
  bool isAccessible(List<Goal> siblingSubGoals) {
    if (parentGoal == null) return true;
    if (isCompleted) return true;
    if (parentGoal?.allowUnorderedCompletion ?? false) {
      return true;
    }

    final currentIndex = siblingSubGoals.indexWhere((g) => g.id == id);
    if (currentIndex <= 0) return true;

    for (var i = 0; i < currentIndex; i++) {
      if (!siblingSubGoals[i].isCompleted) {
        return false;
      }
    }

    return true;
  }
}

extension GoalDeadlineX on Goal {
  DateTime get effectiveDeadline {
    if (deadline != null) {
      return deadline!;
    }
    return timePeriod.timeValue.getEndOfTimePeriod(timePeriod.timePeriodType);
  }

  // walks up through empty-name ancestors (day containers etc)
  String get displayName {
    if (name.isNotEmpty) return name;
    var current = parentGoal;
    while (current != null && current.name.isEmpty) {
      current = current.parentGoal;
    }
    return current?.name ?? '';
  }

  // skip container goals when navigating (they're structural, not user-facing)
  Goal get navigableGoal {
    var current = this;
    while (current.isContainer) {
      final parent = current.parentGoal;
      if (parent == null) break;
      current = parent;
    }
    return current;
  }

  // negative if overdue
  int get daysUntilDeadline => effectiveDeadline.daysUntil();
}

extension GoalTreeSearchX on List<Goal> {
  Goal? findById(String id) {
    for (final goal in this) {
      if (goal.id == id) return goal;
      final found = goal.subGoals.findById(id);
      if (found != null) return found;
    }
    return null;
  }

  Infocard? findInfocardById(String id) {
    for (final goal in this) {
      final found = goal.findInfocardInTree(id);
      if (found != null) return found;
    }
    return null;
  }
}

extension GoalListFilterX on List<Goal> {
  List<Goal> get topLevel => where((g) => g.parentGoal == null).toList();

  List<Goal> compatibleForLinking(TimePeriodType timePeriodType) {
    return where(
      (g) =>
          g.timePeriod.timePeriodType == timePeriodType &&
          !g.isDeleted &&
          !g.isCompleted,
    ).toList();
  }

  List<Goal> get active =>
      where((g) => !g.isCompleted && !g.isDeleted).toList();

  List<Goal> get completedGoals => where((g) => g.isCompleted).toList();
}

extension GoalTaskProgressX on Goal {
  int get completedTaskCount =>
      connectedTasks.where((t) => t.isCompleted && !t.isDeleted).length;

  int get totalTaskCount => connectedTasks.where((t) => !t.isDeleted).length;

  bool get hasLinkedTasks => connectedTasks.isNotEmpty;

  bool get hasAnyActiveTasksInTree {
    if (connectedTasks.any((t) => !t.isDeleted)) return true;
    return subGoals.any((g) => g.hasAnyActiveTasksInTree);
  }

  int get activeTaskCountInTree {
    var count = connectedTasks.where((t) => !t.isDeleted).length;
    for (final subGoal in subGoals) {
      count += subGoal.activeTaskCountInTree;
    }
    return count;
  }

  Infocard? findInfocardInTree(String infocardId) {
    for (final infocard in connectedInfocards) {
      if (infocard.id == infocardId) return infocard;
    }
    for (final subGoal in subGoals) {
      final found = subGoal.findInfocardInTree(infocardId);
      if (found != null) return found;
    }
    return null;
  }
}

// guided journals are optional reflections, they don't gate completion or unlock
extension GoalContentCompletionX on Goal {
  bool get isContentComplete {
    final activeTasks = connectedTasks.where((t) => !t.isDeleted);
    final allTasksDone =
        activeTasks.isEmpty || activeTasks.every((t) => t.isCompleted);
    return allTasksDone && allInfocardsRead;
  }

  bool get isContentCompleteHierarchically {
    if (!isContentComplete) return false;
    for (final subGoal in subGoals) {
      if (!subGoal.isContentCompleteHierarchically) return false;
    }
    return true;
  }
}

extension GoalInfocardProgressX on Goal {
  int get readInfocardCount =>
      connectedInfocards.where((ic) => ic.isRead && !ic.isDeleted).length;

  int get totalInfocardCount =>
      connectedInfocards.where((ic) => !ic.isDeleted).length;

  bool get allInfocardsRead => readInfocardCount == totalInfocardCount;

  bool get allInfocardsReadHierarchically {
    if (!allInfocardsRead) return false;
    for (final subGoal in subGoals) {
      if (!subGoal.allInfocardsReadHierarchically) return false;
    }
    return true;
  }
}

extension GoalGuidedJournalProgressX on Goal {
  int get completedGuidedJournalCount =>
      connectedGuidedJournals.where((gj) => gj.isCompleted).length;

  int get totalGuidedJournalCount => connectedGuidedJournals.length;

  bool get allRequiredGuidedJournalsCompleted => connectedGuidedJournals
      .where((gj) => gj.isRequired)
      .every((gj) => gj.isCompleted);

  bool get allRequiredGuidedJournalsCompletedHierarchically {
    if (!allRequiredGuidedJournalsCompleted) return false;
    for (final subGoal in subGoals) {
      if (!subGoal.allRequiredGuidedJournalsCompletedHierarchically) {
        return false;
      }
    }
    return true;
  }
}

extension GoalHabitProgressX on Goal {
  bool get hasLinkedHabits => connectedHabits.isNotEmpty;

  Goal get rootGoal {
    var current = this;
    while (current.parentGoal != null) {
      current = current.parentGoal!;
    }
    return current;
  }

  // dungeon fights accept any habit from the same root tree
  List<Habit> get hierarchicalConnectedHabits {
    final root = rootGoal;
    final habits = <Habit>[];
    _collectHabits(root, habits);
    return habits;
  }

  static void _collectHabits(Goal goal, List<Habit> result) {
    result.addAll(goal.connectedHabits);
    for (final subGoal in goal.subGoals) {
      _collectHabits(subGoal, result);
    }
  }
}

extension GoalHierarchicalProgressX on Goal {
  double get subGoalProgressFraction => subGoals.isEmpty
      ? 0.0
      : subGoals.where((g) => g.isCompleted).length / subGoals.length;

  int get completedSubGoalCount => subGoals.where((g) => g.isCompleted).length;

  int get hierarchicalCompletedTaskCount {
    var count = completedTaskCount;
    for (final subGoal in subGoals) {
      count += subGoal.hierarchicalCompletedTaskCount;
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

  int get hierarchicalReadInfocardCount {
    var count = readInfocardCount;
    for (final subGoal in subGoals) {
      count += subGoal.hierarchicalReadInfocardCount;
    }
    return count;
  }

  int get hierarchicalTotalInfocardCount {
    var count = totalInfocardCount;
    for (final subGoal in subGoals) {
      count += subGoal.hierarchicalTotalInfocardCount;
    }
    return count;
  }

  int get hierarchicalCompletedGuidedJournalCount {
    var count = completedGuidedJournalCount;
    for (final subGoal in subGoals) {
      count += subGoal.hierarchicalCompletedGuidedJournalCount;
    }
    return count;
  }

  int get hierarchicalTotalGuidedJournalCount {
    var count = totalGuidedJournalCount;
    for (final subGoal in subGoals) {
      count += subGoal.hierarchicalTotalGuidedJournalCount;
    }
    return count;
  }

  int get hierarchicalCompletedItemCount =>
      hierarchicalCompletedTaskCount +
      hierarchicalReadInfocardCount +
      hierarchicalCompletedGuidedJournalCount;

  int get hierarchicalTotalItemCount =>
      hierarchicalTotalTaskCount +
      hierarchicalTotalInfocardCount +
      hierarchicalTotalGuidedJournalCount;

  double get hierarchicalProgressFraction {
    final total = hierarchicalTotalItemCount;
    if (total == 0) return 0;
    return hierarchicalCompletedItemCount / total;
  }

  // locked sub-goals aren't materialized, so use the template for totals
  int fullHierarchicalTotalItemCount(List<PremadeGoal> premadeGoals) {
    if (premadeGoalId == null) return hierarchicalTotalItemCount;

    final premadeGoal = premadeGoals.findById(premadeGoalId!);
    if (premadeGoal == null) return hierarchicalTotalItemCount;

    return _countPremadeItemsRecursively(premadeGoal);
  }

  double fullHierarchicalProgressFraction(List<PremadeGoal> premadeGoals) {
    final total = fullHierarchicalTotalItemCount(premadeGoals);
    if (total == 0) return 0;
    // journals are excluded both sides, they're optional
    final completed =
        hierarchicalCompletedTaskCount + hierarchicalReadInfocardCount;
    return completed / total;
  }

  int _countPremadeItemsRecursively(PremadeGoal pg) {
    // journals excluded, they're optional
    var count = pg.connectedTasks.length + pg.connectedInfocards.length;
    for (final sub in pg.subGoals) {
      count += _countPremadeItemsRecursively(sub);
    }
    return count;
  }
}

// day goals never show a reflection, everything else defers to the service
extension GoalRetrospectionWindowX on Goal {
  bool get isInRetrospectionWindow {
    final periodType = timePeriod.timePeriodType;
    if (periodType == TimePeriodType.day) {
      return false;
    }
    return RetrospectionAvailabilityService.isAvailable(
      type: periodType,
      periodStart: timePeriod.timeValue,
    );
  }

  // keep the section around if the user already started a draft
  bool get hasStartedGuidedJournal =>
      connectedGuidedJournals.any((j) => j.journalEntryId != null);

  bool get shouldShowGuidedJournals =>
      isCompleted || isInRetrospectionWindow || hasStartedGuidedJournal;
}
