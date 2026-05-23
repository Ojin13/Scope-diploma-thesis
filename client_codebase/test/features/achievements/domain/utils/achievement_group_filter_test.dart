import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/achievements/domain/utils/achievement_group_filter.dart';
import 'package:scope_core/layers/data/local/tables/achievements/achievement_category.dart';

void main() {
  AchievementDefinition buildDefinition({
    required String id,
    String? groupId,
    int groupOrder = 0,
    bool isUnlocked = false,
  }) {
    return AchievementDefinition(
      id: id,
      name: 'Test $id',
      description: 'Test description',
      imagePath: 'assets/achievements/$id.png',
      expReward: 0,
      goldReward: 0,
      isSecret: false,
      category: AchievementCategory.habits,
      isDeleted: false,
      groupId: groupId,
      groupOrder: groupOrder,
      isUnlocked: isUnlocked,
    );
  }

  test('returns ungrouped achievements unchanged', () {
    final definitions = [
      buildDefinition(id: 'a'),
      buildDefinition(id: 'b'),
    ];

    final result = filterGroupedAchievements(definitions);

    expect(result.map((d) => d.id), ['a', 'b']);
  });

  test('returns empty list for empty input', () {
    expect(filterGroupedAchievements([]), isEmpty);
  });

  test('shows all tiers when none are unlocked', () {
    final definitions = [
      buildDefinition(id: 's7', groupId: 'streak', groupOrder: 1),
      buildDefinition(id: 's14', groupId: 'streak', groupOrder: 2),
      buildDefinition(id: 's31', groupId: 'streak', groupOrder: 3),
    ];

    final result = filterGroupedAchievements(definitions);

    expect(result.map((d) => d.id), ['s7', 's14', 's31']);
  });

  test('hides lower-tier unlocked achievements', () {
    final definitions = [
      buildDefinition(
        id: 's7',
        groupId: 'streak',
        groupOrder: 1,
        isUnlocked: true,
      ),
      buildDefinition(
        id: 's14',
        groupId: 'streak',
        groupOrder: 2,
        isUnlocked: true,
      ),
      buildDefinition(id: 's31', groupId: 'streak', groupOrder: 3),
      buildDefinition(id: 's100', groupId: 'streak', groupOrder: 4),
    ];

    final result = filterGroupedAchievements(definitions);

    expect(result.map((d) => d.id), ['s14', 's31', 's100']);
  });

  test('shows only highest unlocked when all are unlocked', () {
    final definitions = [
      buildDefinition(
        id: 's7',
        groupId: 'streak',
        groupOrder: 1,
        isUnlocked: true,
      ),
      buildDefinition(
        id: 's14',
        groupId: 'streak',
        groupOrder: 2,
        isUnlocked: true,
      ),
      buildDefinition(
        id: 's31',
        groupId: 'streak',
        groupOrder: 3,
        isUnlocked: true,
      ),
    ];

    final result = filterGroupedAchievements(definitions);

    expect(result.map((d) => d.id), ['s31']);
  });

  test('shows all when only first tier is unlocked', () {
    final definitions = [
      buildDefinition(
        id: 's7',
        groupId: 'streak',
        groupOrder: 1,
        isUnlocked: true,
      ),
      buildDefinition(id: 's14', groupId: 'streak', groupOrder: 2),
      buildDefinition(id: 's31', groupId: 'streak', groupOrder: 3),
    ];

    final result = filterGroupedAchievements(definitions);

    expect(result.map((d) => d.id), ['s7', 's14', 's31']);
  });

  test('handles mixed ungrouped and grouped achievements', () {
    final definitions = [
      buildDefinition(id: 'ungrouped-1'),
      buildDefinition(
        id: 's7',
        groupId: 'streak',
        groupOrder: 1,
        isUnlocked: true,
      ),
      buildDefinition(
        id: 's14',
        groupId: 'streak',
        groupOrder: 2,
        isUnlocked: true,
      ),
      buildDefinition(id: 's31', groupId: 'streak', groupOrder: 3),
      buildDefinition(id: 'ungrouped-2'),
    ];

    final result = filterGroupedAchievements(definitions);

    expect(
      result.map((d) => d.id),
      ['ungrouped-1', 'ungrouped-2', 's14', 's31'],
    );
  });

  test('handles multiple groups independently', () {
    final definitions = [
      buildDefinition(
        id: 's7',
        groupId: 'streak',
        groupOrder: 1,
        isUnlocked: true,
      ),
      buildDefinition(id: 's14', groupId: 'streak', groupOrder: 2),
      buildDefinition(
        id: 'k10',
        groupId: 'kills',
        groupOrder: 1,
        isUnlocked: true,
      ),
      buildDefinition(
        id: 'k50',
        groupId: 'kills',
        groupOrder: 2,
        isUnlocked: true,
      ),
      buildDefinition(id: 'k100', groupId: 'kills', groupOrder: 3),
    ];

    final result = filterGroupedAchievements(definitions);
    final ids = result.map((d) => d.id).toList();

    expect(ids, contains('s7'));
    expect(ids, contains('s14'));
    expect(ids, isNot(contains('k10')));
    expect(ids, contains('k50'));
    expect(ids, contains('k100'));
  });

  test('sorts group by groupOrder regardless of input order', () {
    final definitions = [
      buildDefinition(id: 's31', groupId: 'streak', groupOrder: 3),
      buildDefinition(id: 's7', groupId: 'streak', groupOrder: 1),
      buildDefinition(id: 's14', groupId: 'streak', groupOrder: 2),
    ];

    final result = filterGroupedAchievements(definitions);

    expect(result.map((d) => d.id), ['s7', 's14', 's31']);
  });
}
