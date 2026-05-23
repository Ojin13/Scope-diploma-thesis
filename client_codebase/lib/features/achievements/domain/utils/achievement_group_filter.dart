import 'package:collection/collection.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';

// for each tier group keeps the highest unlocked tier plus all locked ones above
List<AchievementDefinition> filterGroupedAchievements(
  List<AchievementDefinition> definitions,
) {
  final ungrouped = definitions.where((d) => d.groupId == null).toList();
  final grouped = groupBy(
    definitions.where((d) => d.groupId != null),
    (AchievementDefinition d) => d.groupId!,
  );

  final filtered = <AchievementDefinition>[];

  for (final group in grouped.values) {
    final sorted = group.toList()
      ..sort((a, b) => a.groupOrder.compareTo(b.groupOrder));

    AchievementDefinition? highestUnlocked;
    for (final achievement in sorted.reversed) {
      if (achievement.isUnlocked) {
        highestUnlocked = achievement;
        break;
      }
    }

    if (highestUnlocked == null) {
      // show all tiers so the user sees the full progression
      filtered.addAll(sorted);
    } else {
      filtered.addAll(
        sorted.where(
          (a) => a.groupOrder >= highestUnlocked!.groupOrder,
        ),
      );
    }
  }

  return [...ungrouped, ...filtered];
}
