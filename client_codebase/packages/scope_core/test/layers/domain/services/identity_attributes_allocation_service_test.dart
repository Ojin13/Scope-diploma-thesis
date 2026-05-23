import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';
import 'package:scope_core/layers/domain/services/identity_attributes_allocation_service.dart';
import 'package:scope_core/utils/result.dart';

void main() {
  group('IdentityAttributesAllocationService', () {
    test('calculateTotalSkillPoints uses level-1 progression', () {
      expect(
        IdentityAttributesAllocationService.calculateTotalSkillPoints(
          level: 1,
          pointsPerLevel: 3,
        ),
        0,
      );
      expect(
        IdentityAttributesAllocationService.calculateTotalSkillPoints(
          level: 5,
          pointsPerLevel: 3,
        ),
        12,
      );
    });

    test('calculateSpentSkillPoints sums differences from baseline', () {
      const baseline = IdentityAttributesContainer(
        armor: 1,
        strength: 2,
        intelligence: 3,
        speed: 4,
        luck: 5,
        vitality: 6,
      );
      const current = IdentityAttributesContainer(
        armor: 2,
        strength: 3,
        intelligence: 5,
        speed: 4,
        luck: 7,
        vitality: 8,
      );

      final spent =
          IdentityAttributesAllocationService.calculateSpentSkillPoints(
            current: current,
            baseline: baseline,
          );

      expect(spent, 8);
    });

    test('calculateAvailableSkillPoints subtracts spent and pending', () {
      const baseline = IdentityAttributesContainer.zero();
      const current = IdentityAttributesContainer(
        armor: 2,
        strength: 1,
        intelligence: 0,
        speed: 0,
        luck: 0,
        vitality: 0,
      );

      final available =
          IdentityAttributesAllocationService.calculateAvailableSkillPoints(
            level: 3,
            current: current,
            baseline: baseline,
            pendingTotal: 1,
            pointsPerLevel: 3,
          );

      expect(available, 2);
    });

    test('validateAllocation fails when below baseline', () {
      final result = IdentityAttributesAllocationService.validateAllocation(
        target: const IdentityAttributesContainer(
          armor: 0,
          strength: 2,
          intelligence: 3,
          speed: 4,
          luck: 5,
          vitality: 6,
        ),
        baseline: const IdentityAttributesContainer(
          armor: 1,
          strength: 2,
          intelligence: 3,
          speed: 4,
          luck: 5,
          vitality: 6,
        ),
        level: 10,
        rules: const GameStatsAllocationRules(
          maxStatValue: 99,
          pointsPerLevel: 3,
        ),
      );

      expect(result, isA<Failure<void>>());
    });

    test('validateAllocation fails when stat exceeds cap', () {
      final result = IdentityAttributesAllocationService.validateAllocation(
        target: const IdentityAttributesContainer(
          armor: 100,
          strength: 0,
          intelligence: 0,
          speed: 0,
          luck: 0,
          vitality: 0,
        ),
        baseline: const IdentityAttributesContainer.zero(),
        level: 99,
        rules: const GameStatsAllocationRules(
          maxStatValue: 99,
          pointsPerLevel: 3,
        ),
      );

      expect(result, isA<Failure<void>>());
    });

    test('validateAllocation fails when spent points exceed total', () {
      final result = IdentityAttributesAllocationService.validateAllocation(
        target: const IdentityAttributesContainer(
          armor: 4,
          strength: 0,
          intelligence: 0,
          speed: 0,
          luck: 0,
          vitality: 0,
        ),
        baseline: const IdentityAttributesContainer.zero(),
        level: 2,
        rules: const GameStatsAllocationRules(
          maxStatValue: 99,
          pointsPerLevel: 3,
        ),
      );

      expect(result, isA<Failure<void>>());
    });

    test('validateAllocation succeeds for valid target', () {
      final result = IdentityAttributesAllocationService.validateAllocation(
        target: const IdentityAttributesContainer(
          armor: 2,
          strength: 1,
          intelligence: 0,
          speed: 0,
          luck: 0,
          vitality: 0,
        ),
        baseline: const IdentityAttributesContainer.zero(),
        level: 2,
        rules: const GameStatsAllocationRules(
          maxStatValue: 99,
          pointsPerLevel: 3,
        ),
      );

      expect(result, isA<Success<void>>());
    });
  });
}
