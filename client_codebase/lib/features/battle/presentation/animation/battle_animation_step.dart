import 'package:scope/features/battle/presentation/models/battle_damage_info.dart';

// Atomic visual instructions the orchestrator executes sequentially. Each step represents a
// single animation action or state mutation. The orchestrator awaits each step's completion
// before advancing, except for ParallelStep which runs multiple steps concurrently.
sealed class AnimationStep {
  const AnimationStep();
}

class WaitStep extends AnimationStep {
  const WaitStep(this.duration);
  final Duration duration;
}

class ApplyStateStep extends AnimationStep {
  const ApplyStateStep(this.apply);

  final void Function() apply;
}

class HighlightUnitStep extends AnimationStep {
  const HighlightUnitStep(this.unitId);
  final String unitId;
}

class StatsDisplayStep extends AnimationStep {
  const StatsDisplayStep(this.unitId);
  final String unitId;
}

class TimelineUpdateStep extends AnimationStep {
  const TimelineUpdateStep(this.preview);
  final List<dynamic> preview;
}

class HpDrainStep extends AnimationStep {
  const HpDrainStep({
    required this.unitId,
    required this.fromHp,
    required this.toHp,
    required this.maxHp,
  });

  final String unitId;
  final int fromHp;
  final int toHp;
  final int maxHp;
}

class DamageNumberStep extends AnimationStep {
  const DamageNumberStep({
    required this.unitId,
    required this.info,
  });

  final String unitId;
  final BattleDamageInfo info;
}

class SetBattleStatusTextStep extends AnimationStep {
  const SetBattleStatusTextStep(this.text);

  final String text;
}

class ClearBattleStatusTextStep extends AnimationStep {
  const ClearBattleStatusTextStep();
}

class ShakeStep extends AnimationStep {
  const ShakeStep({
    required this.unitId,
    this.isCritical = false,
  });

  final String unitId;
  final bool isCritical;
}

enum FlashType { white, green, purple }

class FlashStep extends AnimationStep {
  const FlashStep({
    required this.unitId,
    required this.flashType,
  });

  final String unitId;
  final FlashType flashType;
}

class HapticStep extends AnimationStep {
  const HapticStep(this.intensity);
  final HapticIntensity intensity;
}

enum HapticIntensity { light, medium, heavy }

enum ProjectileType {
  meleeProjectile,
  magicProjectile,
  arrowProjectile,
  clawsProjectile,
}

enum LungeType { melee, cast }

enum AuraType { gold, purple, blue, green }

class ProjectileStep extends AnimationStep {
  const ProjectileStep({
    required this.fromUnitId,
    required this.toUnitId,
    required this.projectileType,
    this.isArc = false,
    this.isInstantOnTarget = false,
    this.duration,
  });

  final String fromUnitId;
  final String toUnitId;
  final ProjectileType projectileType;
  final bool isArc;
  final bool isInstantOnTarget;
  final Duration? duration;
}

class LungeStep extends AnimationStep {
  const LungeStep({
    required this.unitId,
    required this.targetUnitId,
    required this.lungeType,
  });

  final String unitId;
  final String targetUnitId;
  final LungeType lungeType;
}

class HitstopStep extends AnimationStep {
  const HitstopStep(this.duration);
  final Duration duration;
}

class TurnStartPulseStep extends AnimationStep {
  const TurnStartPulseStep(this.unitId);
  final String unitId;
}

class AuraPulseStep extends AnimationStep {
  const AuraPulseStep({
    required this.unitId,
    required this.auraType,
  });

  final String unitId;
  final AuraType auraType;
}

class DeathStep extends AnimationStep {
  const DeathStep(this.unitId);
  final String unitId;
}

class ScreenShakeStep extends AnimationStep {
  const ScreenShakeStep({this.intense = false});
  final bool intense;
}

// Spawn a tendril from attackerId to targetId and animate its extension over duration. After
// extension completes the tendril remains attached and live-tracks both unit positions until
// a matching TendrilReleaseStep runs.
class TendrilExtendStep extends AnimationStep {
  const TendrilExtendStep({
    required this.attackerId,
    required this.targetId,
    required this.duration,
  });

  final String attackerId;
  final String targetId;
  final Duration duration;
}

class TendrilReleaseStep extends AnimationStep {
  const TendrilReleaseStep({
    required this.attackerId,
    required this.duration,
  });

  final String attackerId;
  final Duration duration;
}

// Instantly clear all active tendril visuals. Defensive cleanup used at turn boundaries so
// stale tendrils never leak across turns.
class ClearAllTendrilsStep extends AnimationStep {
  const ClearAllTendrilsStep();
}

class ParallelStep extends AnimationStep {
  const ParallelStep(this.steps);
  final List<AnimationStep> steps;
}
