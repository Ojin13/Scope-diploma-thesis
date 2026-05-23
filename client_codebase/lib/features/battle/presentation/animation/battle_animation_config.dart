// Centralized timing and distance constants for battle animations. All durations and
// distances are tuned here so choreography adjustments don't require hunting through widget
// code.
class BattleAnimationConfig {
  const BattleAnimationConfig._();

  static const Duration hpDrainDuration = Duration(milliseconds: 400);

  static const Duration ghostBarDuration = Duration(milliseconds: 800);

  static const Duration ghostBarDelay = Duration(milliseconds: 200);

  static const Duration damageNumberDuration = Duration(milliseconds: 800);

  static const double damageNumberFloatDistance = 45;

  static const double damageNumberPopScale = 1.3;

  static const double damageNumberCritPopScale = 1.6;

  static const Duration shakeDuration = Duration(milliseconds: 200);

  static const Duration critShakeDuration = Duration(milliseconds: 300);

  static const double shakeIntensity = 4;

  static const double critShakeIntensity = 7;

  static const Duration flashDuration = Duration(milliseconds: 120);

  static const Duration lungeDuration = Duration(milliseconds: 150);

  static const double lungeMeleeDistancePx = 28;

  static const double lungeRangedBobDistance = 12;

  static const Duration projectileDuration = Duration(milliseconds: 300);

  static const double imageProjectileSize = 26;

  static const double largeImageProjectileSize = 75;

  static const double clawsProjectileSize = 100;

  static const Duration formationSlideDuration = Duration(milliseconds: 400);

  static const Duration hitstopNormal = Duration(milliseconds: 80);

  static const Duration hitstopCritical = Duration(milliseconds: 150);

  static const Duration postImpactPause = Duration(milliseconds: 80);

  static const Duration turnStartedPause = Duration(milliseconds: 200);

  static const Duration statusIndicatorPause = Duration(milliseconds: 1100);

  static const Duration turnSkippedPause = Duration(milliseconds: 400);

  static const Duration unitDefeatedPause = Duration(milliseconds: 80);

  static const Duration positionSwappedPause = Duration(milliseconds: 500);

  static const Duration formationShiftedPause = Duration(milliseconds: 400);

  static const Duration effectPause = Duration(milliseconds: 240);

  static const Duration skillUsedPause = statusIndicatorPause;

  static const Duration statusRemovedPause = Duration(milliseconds: 600);

  static const Duration effectExpiredPause = Duration(milliseconds: 300);

  static const Duration turnStartPulseDuration = Duration(milliseconds: 200);

  static const Duration auraPulseDuration = Duration(milliseconds: 300);

  static const double auraPulseScale = 1.1;

  static const Duration deathFlashHold = Duration(milliseconds: 100);

  static const Duration deathCollapseDuration = Duration(milliseconds: 400);

  static const Duration screenShakeDuration = Duration(milliseconds: 150);

  static const double screenShakeAmplitude = 3;

  static const double screenShakeAmplitudeStrong = 4;

  static const Duration screenShakeFrame = Duration(milliseconds: 16);
}
