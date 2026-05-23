import 'dart:async';

import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_rewards.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_bundle.dart';
import 'package:scope/features/battle/presentation/animation/projectile_overlay.dart';
import 'package:scope/features/battle/presentation/widgets/boss_phase_portrait.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/widgets/item_list_card.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_design/scope_design.dart';

class BossPhaseDisplay extends StatefulWidget {
  const BossPhaseDisplay({
    required this.avatarUnit,
    required this.bossUnit,
    required this.animationQueue,
    required this.onAnimationComplete,
    required this.onBossPhaseStart,
    required this.onContinue,
    this.outcome,
    this.rewards,
    this.transitionLabel = 'Boss Phase!',
    super.key,
  });

  final BattleUnit? avatarUnit;
  final BattleUnit? bossUnit;
  final List<BattleEvent> animationQueue;
  final BattleOutcome? outcome;
  final BattleRewards? rewards;
  final VoidCallback onAnimationComplete;
  final VoidCallback onBossPhaseStart;
  final VoidCallback onContinue;
  final String transitionLabel;

  @override
  State<BossPhaseDisplay> createState() => _BossPhaseDisplayState();
}

class _BossPhaseDisplayState extends State<BossPhaseDisplay> {
  late final BattleAnimationBundle _bundle;
  final GlobalKey<ProjectileOverlayState> _projectileOverlayKey = GlobalKey();

  bool _hasStartedBossPhase = false;
  bool _showResult = false;
  Timer? _transitionTimer;

  @override
  void initState() {
    super.initState();
    _bundle = BattleAnimationBundle(
      onStateUpdate: () {
        if (mounted) setState(() {});
      },
      onComplete: () {
        if (mounted) {
          setState(() {
            _showResult = true;
          });
          widget.onAnimationComplete();
        }
      },
      isMounted: () => mounted,
    );

    _syncDisplayedUnits();

    if (widget.animationQueue.isEmpty && !_hasStartedBossPhase) {
      _hasStartedBossPhase = true;
      _transitionTimer = Timer(const Duration(milliseconds: 1500), () {
        if (mounted) {
          widget.onBossPhaseStart();
        }
      });
    } else if (widget.animationQueue.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _bundle.registry.projectileOverlay = _projectileOverlayKey.currentState;
        _bundle.orchestrator.processQueue(widget.animationQueue);
      });
    }
  }

  @override
  void didUpdateWidget(covariant BossPhaseDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.avatarUnit != null &&
        !_bundle.displayState.displayedUnits.containsKey(
          widget.avatarUnit!.id,
        )) {
      _bundle.displayState.displayedUnits[widget.avatarUnit!.id] =
          widget.avatarUnit!;
    }
    if (widget.bossUnit != null &&
        !_bundle.displayState.displayedUnits.containsKey(widget.bossUnit!.id)) {
      _bundle.displayState.displayedUnits[widget.bossUnit!.id] =
          widget.bossUnit!;
    }

    if (widget.animationQueue.isNotEmpty && !_bundle.orchestrator.isRunning) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _bundle.orchestrator.isRunning) return;
        _bundle.registry.projectileOverlay = _projectileOverlayKey.currentState;
        _bundle.orchestrator.processQueue(widget.animationQueue);
      });
    }
  }

  void _syncDisplayedUnits() {
    final units = <BattleUnit>[
      if (widget.avatarUnit != null) widget.avatarUnit!,
      if (widget.bossUnit != null) widget.bossUnit!,
    ];
    _bundle.displayState.syncFromBlocState(units);
  }

  @override
  void dispose() {
    _transitionTimer?.cancel();
    _bundle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayed = _bundle.displayState.displayedUnits;
    final displayedAvatar = widget.avatarUnit != null
        ? displayed[widget.avatarUnit!.id]
        : null;
    final displayedBoss = widget.bossUnit != null
        ? displayed[widget.bossUnit!.id]
        : null;

    if (widget.animationQueue.isEmpty &&
        displayedBoss == null &&
        !_showResult) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.whatshot, size: 64),
            const SizedBox(height: AppSpacing.md),
            AppText.title(widget.transitionLabel),
          ],
        ),
      );
    }

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.sm,
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  // Portraits.
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (displayedAvatar != null)
                          Expanded(
                            child: Center(
                              child: BossPhasePortrait(
                                unit: displayedAvatar,
                                isPlayerSide: true,
                                unitRegistry: _bundle.registry,
                              ),
                            ),
                          ),
                        if (displayedBoss != null)
                          Expanded(
                            child: Center(
                              child: BossPhasePortrait(
                                unit: displayedBoss,
                                isPlayerSide: false,
                                unitRegistry: _bundle.registry,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),

              if (_showResult && widget.outcome != null) ...[
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: _BossResultLabel(outcome: widget.outcome!),
                ),
                if (widget.outcome!.result == BattleResult.victory &&
                    widget.rewards != null)
                  Positioned(
                    left: AppSpacing.lg,
                    right: AppSpacing.lg,
                    top: 48,
                    child: _BossRewardsSection(rewards: widget.rewards!),
                  ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: MediaQuery.paddingOf(context).bottom,
                  child: _BossContinueButton(
                    outcome: widget.outcome!,
                    onContinue: widget.onContinue,
                  ),
                ),
              ],
            ],
          ),
        ),

        // Projectile overlay.
        Positioned.fill(
          child: IgnorePointer(
            child: ProjectileOverlay(key: _projectileOverlayKey),
          ),
        ),
      ],
    );
  }
}

class _BossResultLabel extends StatelessWidget {
  const _BossResultLabel({required this.outcome});

  final BattleOutcome outcome;

  @override
  Widget build(BuildContext context) {
    final isVictory = outcome.result == BattleResult.victory;

    return Center(
      child: AppText.heading(
        isVictory ? 'Victory!' : 'Defeat',
        color: isVictory ? AppColorType.ternary : AppColorType.error,
        fontFamily: AppFontFamily.eightBitDragon,
      ),
    );
  }
}

class _BossRewardsSection extends StatelessWidget {
  const _BossRewardsSection({required this.rewards});

  final BattleRewards rewards;

  @override
  Widget build(BuildContext context) {
    final item = rewards.droppedItem;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText.body(
              'Earned ',
              boldText: true,
            ),
            GoldAmount(
              customGoldAmount: rewards.goldEarned,
              staticLabel: true,
            ),
          ],
        ),
        if (item != null) ...[
          const SizedBox(height: AppSpacing.sm),
          AppText.small(
            'Item dropped!',
            colorType: AppColorType.ternary,
            boldText: true,
          ),
          const SizedBox(height: AppSpacing.smx),
          ItemListCard(
            imagePath: item.imagePath,
            title: item.name,
            description: item.description,
            itemTypeLabel: item.itemType.displayName,
            rarity: item.rarity,
            itemLevel: item.itemLevel,
          ),
        ],
      ],
    );
  }
}

class _BossContinueButton extends StatelessWidget {
  const _BossContinueButton({
    required this.outcome,
    required this.onContinue,
  });

  final BattleOutcome outcome;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: AppButton.largePrimary(
        text: 'Continue',
        onPressed: onContinue,
        fullWidth: true,
      ),
    );
  }
}
