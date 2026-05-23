import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_filter_enums.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';

class PremadeGoalFilterService {
  static List<PremadeGoal> filterAndSort({
    required List<PremadeGoal> goals,
    required PremadeGoalSortField sortField,
    required PremadeGoalSortDirection sortDirection,
    String searchQuery = '',
    GoalCategoryType? category,
    PremadeGoalDurationFilter? duration,
  }) {
    var filtered = goals.toList();

    if (searchQuery.isNotEmpty) {
      final lowerQuery = searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (g) =>
                g.name.toLowerCase().contains(lowerQuery) ||
                g.description.toLowerCase().contains(lowerQuery),
          )
          .toList();
    }

    if (category != null) {
      filtered = filtered.where((g) => g.categoryType == category).toList();
    }

    if (duration != null) {
      filtered = filtered.where((g) {
        final months = g.durationInMonths;
        return switch (duration) {
          PremadeGoalDurationFilter.weekly => months < 1,
          PremadeGoalDurationFilter.oneMonth => months == 1,
          PremadeGoalDurationFilter.medium => months >= 2 && months <= 6,
          PremadeGoalDurationFilter.long => months > 6,
        };
      }).toList();
    }

    final multiplier = sortDirection == PremadeGoalSortDirection.ascending
        ? 1
        : -1;
    switch (sortField) {
      case PremadeGoalSortField.popularity:
        filtered.sort(
          (a, b) => a.numberOfUsers.compareTo(b.numberOfUsers) * multiplier,
        );
      case PremadeGoalSortField.name:
        filtered.sort(
          (a, b) =>
              a.name.toLowerCase().compareTo(b.name.toLowerCase()) * multiplier,
        );
      case PremadeGoalSortField.newest:
        filtered.sort(
          (a, b) => a.createdAt.compareTo(b.createdAt) * multiplier,
        );
    }

    return filtered;
  }
}
