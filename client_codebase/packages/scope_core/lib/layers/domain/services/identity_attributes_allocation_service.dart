import 'dart:math';

import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';
import 'package:scope_core/utils/result.dart';

class GameStatsAllocationRules {
  const GameStatsAllocationRules({
    required this.maxStatValue,
    required this.pointsPerLevel,
  });

  final int maxStatValue;
  final int pointsPerLevel;
}

// Allocation math for any entity with six game stats.
class IdentityAttributesAllocationService {
  IdentityAttributesAllocationService._();

  static int calculateTotalSkillPoints({
    required int level,
    required int pointsPerLevel,
  }) {
    return max(0, (level - 1) * pointsPerLevel);
  }

  static int calculateSpentSkillPoints({
    required IdentityAttributesContainer current,
    required IdentityAttributesContainer baseline,
  }) {
    return (current.armor - baseline.armor) +
        (current.strength - baseline.strength) +
        (current.intelligence - baseline.intelligence) +
        (current.speed - baseline.speed) +
        (current.luck - baseline.luck) +
        (current.vitality - baseline.vitality);
  }

  static int calculateAvailableSkillPoints({
    required int level,
    required IdentityAttributesContainer current,
    required IdentityAttributesContainer baseline,
    required int pendingTotal,
    required int pointsPerLevel,
  }) {
    return calculateTotalSkillPoints(
          level: level,
          pointsPerLevel: pointsPerLevel,
        ) -
        calculateSpentSkillPoints(current: current, baseline: baseline) -
        pendingTotal;
  }

  static Result<void> validateAllocation({
    required IdentityAttributesContainer target,
    required IdentityAttributesContainer baseline,
    required int level,
    required GameStatsAllocationRules rules,
  }) {
    for (final statType in IdentityAttributes.values) {
      final targetValue = target.valueOf(statType);
      final baselineValue = baseline.valueOf(statType);

      if (targetValue < baselineValue) {
        return const Failure('Cannot set stats below initial values');
      }

      if (targetValue > rules.maxStatValue) {
        return Failure('Stat values cannot exceed ${rules.maxStatValue}');
      }
    }

    final spent = calculateSpentSkillPoints(
      current: target,
      baseline: baseline,
    );
    final totalAvailable = calculateTotalSkillPoints(
      level: level,
      pointsPerLevel: rules.pointsPerLevel,
    );

    if (spent > totalAvailable) {
      return const Failure('Not enough skill points available');
    }

    return const Success(null);
  }
}
