import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope_design/scope_design.dart';

// Encounter intro shown before an arena PvP battle. Displays the opponent's class
// image, name, class, and level with staggered entrance animations. After a hold period the
// entire overlay fades out and calls onComplete.
class ArenaEncounterIntro extends StatefulWidget {
  const ArenaEncounterIntro({
    required this.opponentUnit,
    required this.onComplete,
    super.key,
  });

  final BattleUnit opponentUnit;
  final VoidCallback onComplete;

  @override
  State<ArenaEncounterIntro> createState() => _ArenaEncounterIntroState();
}

class _ArenaEncounterIntroState extends State<ArenaEncounterIntro>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeOutController;
  Timer? _exitTimer;

  static const _holdDuration = Duration(milliseconds: 3000);

  static const _fadeOutDuration = Duration(milliseconds: 500);

  @override
  void initState() {
    super.initState();
    _fadeOutController = AnimationController(
      vsync: this,
      duration: _fadeOutDuration,
      value: 1, // Start fully visible.
    );

    _exitTimer = Timer(_holdDuration, _startFadeOut);
  }

  void _startFadeOut() {
    if (!mounted) return;
    _fadeOutController.reverse().then((_) {
      if (mounted) {
        widget.onComplete();
      }
    });
  }

  @override
  void dispose() {
    _exitTimer?.cancel();
    _fadeOutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final opponent = widget.opponentUnit;
    final avatarClass = opponent.avatarClass;
    final className = avatarClass != null
        ? '${avatarClass.name[0].toUpperCase()}${avatarClass.name.substring(1)}'
        : 'Warrior';
    final imagePath = avatarClass?.defaultProfileAssetPath ?? '';

    final levelLabel = opponent.level != null
        ? 'Level ${opponent.level} $className'
        : className;

    return FadeTransition(
      opacity: _fadeOutController,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (imagePath.isNotEmpty)
                AppContainer(
                  width: 160,
                  height: 160,
                  showBorder: true,
                  borderColor: AppColorType.error,
                  borderWidth: 5,
                  backgroundColor: AppColorType.containerDark,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppRadius.smallRadius,
                    ),
                    child: Image.asset(
                      imagePath,
                      width: 140,
                      height: 140,
                      fit: BoxFit.cover,
                    ),
                  ),
                ).animate().fade(duration: 400.ms),

              const SizedBox(height: AppSpacing.md),

              // Opponent name.
              AppText.heading(
                    opponent.name,
                    textAlign: TextAlign.center,
                    fontFamily: AppFontFamily.eightBitDragon,
                  )
                  .animate()
                  .fade(delay: 300.ms, duration: 400.ms)
                  .slideY(begin: 0.3, duration: 400.ms),

              const SizedBox(height: AppSpacing.sm),

              // Level and class.
              AppText.body(
                    levelLabel,
                    colorType: AppColorType.ternary,
                    textAlign: TextAlign.center,
                    boldText: true,
                  )
                  .animate()
                  .fade(delay: 500.ms, duration: 400.ms)
                  .slideY(begin: 0.3, duration: 400.ms),

              const SizedBox(height: AppSpacing.sm),

              // Narrative text.
              AppText.medium(
                '${opponent.name} crosses your path\nand stares you down menacingly!',
                colorType: AppColorType.textPrimary,
                textAlign: TextAlign.center,
                boldText: true,
              ).animate().fade(delay: 900.ms, duration: 500.ms),
            ],
          ),
        ),
      ),
    );
  }
}
