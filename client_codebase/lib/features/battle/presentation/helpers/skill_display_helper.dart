import 'package:scope/features/battle/domain/models/target_scope.dart';

abstract final class SkillDisplayHelper {
  static String targetScopeLabel(TargetScope scope) {
    return switch (scope) {
      TargetScope.singleFrontOnly => 'front enemy only',
      TargetScope.singleAny => 'any single enemy',
      TargetScope.allEnemies => 'all enemies',
      TargetScope.singleAlly => 'single ally',
      TargetScope.allAllies => 'all allies',
      TargetScope.selfOnly => 'self only',
    };
  }
}
