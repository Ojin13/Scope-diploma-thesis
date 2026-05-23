import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/services/identity_attributes_allocation_service.dart';
import 'package:scope_core/services/experience_service.dart';

class AvatarStatsService {
  AvatarStatsService._();

  static const int maxStatValue = 99;
  static const int skillPointsPerLevel = 3;
  static const GameStatsAllocationRules allocationRules =
      GameStatsAllocationRules(
        maxStatValue: maxStatValue,
        pointsPerLevel: skillPointsPerLevel,
      );

  // 17 points per class.
  static const Map<AvatarClass, IdentityAttributesContainer> _initialStats = {
    AvatarClass.knight: IdentityAttributesContainer(
      armor: 5,
      strength: 3,
      intelligence: 1,
      speed: 2,
      luck: 1,
      vitality: 5,
    ),
    AvatarClass.wizard: IdentityAttributesContainer(
      armor: 1,
      strength: 2,
      intelligence: 9,
      speed: 2,
      luck: 2,
      vitality: 1,
    ),
    AvatarClass.archer: IdentityAttributesContainer(
      armor: 2,
      strength: 3,
      intelligence: 1,
      speed: 3,
      luck: 5,
      vitality: 3,
    ),
    AvatarClass.rogue: IdentityAttributesContainer(
      armor: 1,
      strength: 3,
      intelligence: 1,
      speed: 6,
      luck: 3,
      vitality: 3,
    ),
  };

  // Fallback when the class is not recognized.
  static const IdentityAttributesContainer _defaultStats =
      IdentityAttributesContainer(
        armor: 2,
        strength: 3,
        intelligence: 2,
        speed: 4,
        luck: 2,
        vitality: 4,
      );

  static IdentityAttributesContainer getInitialStats(AvatarClass avatarClass) {
    return _initialStats[avatarClass] ?? _defaultStats;
  }

  static IdentityAttributesContainer toGameStats(AppUser user) {
    return IdentityAttributesContainer(
      armor: user.armor,
      strength: user.strength,
      intelligence: user.intelligence,
      speed: user.speed,
      luck: user.luck,
      vitality: user.vitality,
    );
  }

  static int calculateLevel(AppUser user) {
    return ExperienceService.calculateLevelFromExperience(user.expAmount);
  }

  static int calculateAvailableSkillPoints({
    required AppUser user,
    required int pendingTotal,
  }) {
    return IdentityAttributesAllocationService.calculateAvailableSkillPoints(
      level: calculateLevel(user),
      current: toGameStats(user),
      baseline: getInitialStats(user.avatarClass!),
      pendingTotal: pendingTotal,
      pointsPerLevel: skillPointsPerLevel,
    );
  }
}
