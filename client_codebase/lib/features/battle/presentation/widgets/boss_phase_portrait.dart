import 'package:flutter/material.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_animation_mixin.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';
import 'package:scope/features/battle/presentation/widgets/animated_damage_text.dart';
import 'package:scope/features/battle/presentation/widgets/animated_hp_bar.dart';
import 'package:scope/features/battle/presentation/widgets/battle_portrait_frame.dart';
import 'package:scope/features/battle/presentation/widgets/boss_fight_info_card.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_cache_repository.dart';
import 'package:scope_core/layers/domain/repository/image_cache/image_key.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_design/scope_design.dart';

class BossPhasePortrait extends StatefulWidget {
  const BossPhasePortrait({
    required this.unit,
    required this.isPlayerSide,
    required this.unitRegistry,
    super.key,
  });

  final BattleUnit unit;
  final bool isPlayerSide;
  final BattleUnitRegistry unitRegistry;

  static const double horizontalPadding = AppSpacing.sm;

  @override
  State<BossPhasePortrait> createState() => _BossPhasePortraitState();
}

class _BossPhasePortraitState extends State<BossPhasePortrait>
    with TickerProviderStateMixin, BattleUnitAnimationMixin<BossPhasePortrait> {
  final GlobalKey _unitKey = GlobalKey();
  final GlobalKey<AnimatedHpBarState> _hpBarKey = GlobalKey();

  String? _avatarImageUrl;
  String? _avatarImageCacheKey;

  @override
  BattleUnitRegistry get unitRegistry => widget.unitRegistry;

  @override
  String get animationUnitId => widget.unit.id;

  @override
  bool get isPlayerSide => widget.isPlayerSide;

  @override
  GlobalKey get unitKey => _unitKey;

  @override
  GlobalKey<AnimatedHpBarState> get hpBarKey => _hpBarKey;

  // Lifecycle

  @override
  void initState() {
    super.initState();
    registerUnit();
    _loadAvatarImageIfNeeded();
  }

  @override
  void didUpdateWidget(covariant BossPhasePortrait oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.unit.id != widget.unit.id) {
      unregisterUnit(oldWidget.unit.id);
      registerUnit();
      _loadAvatarImageIfNeeded();
    }
  }

  @override
  void dispose() {
    unregisterUnit(widget.unit.id);
    disposeAnimationControllers();
    super.dispose();
  }

  // Avatar image loading (unique to boss phase portraits)

  // For avatar units, resolve the profile picture filename to a signed URL. Skips network
  // loading for local asset paths (default class profile images).
  Future<void> _loadAvatarImageIfNeeded() async {
    if (widget.unit.sourceType != BattleUnitType.avatar) return;
    if (widget.unit.imagePath.isEmpty) return;
    if (widget.unit.sourceEntityId == null) return;
    // Local asset paths (e.g., default avatar class images) don't need network resolution - they
    // are rendered directly via Image.asset.
    if (widget.unit.imagePath.startsWith('lib/')) return;

    final imageCacheRepo = getIt<ImageCacheRepository>();
    final result = await imageCacheRepo.getImage(
      ImageKey.profile(widget.unit.sourceEntityId!, widget.unit.imagePath),
    );

    if (!mounted) return;
    switch (result) {
      case Success(:final value):
        setState(() {
          _avatarImageUrl = value.signedUrl;
          _avatarImageCacheKey = value.cacheKey;
        });
      case Failure():
        break;
    }
  }

  @override
  Offset calculateLungeTarget(LungeType lungeType, Offset? targetOffset) {
    final direction = isPlayerSide ? 1.0 : -1.0;
    return Offset(
      BattleAnimationConfig.lungeRangedBobDistance * direction * 1.5,
      0,
    );
  }

  @override
  Widget build(BuildContext context) {
    final fraction = widget.unit.maxHp > 0
        ? (widget.unit.currentHp / widget.unit.maxHp).clamp(0.0, 1.0)
        : 0.0;

    final stats = widget.unit.combatSheet;

    final isAvatarWithImage =
        widget.unit.sourceType == BattleUnitType.avatar &&
        _avatarImageUrl != null &&
        _avatarImageUrl!.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: BossPhasePortrait.horizontalPadding,
      ),
      child: Transform.translate(
        offset: Offset(shakeOffset, 0) + lungeOffset,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final portraitSize = constraints.maxWidth;

            return Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 36),

                    // Portrait image with border and flash overlay.
                    Container(
                      key: _unitKey,
                      child: BattlePortraitFrame(
                        size: portraitSize,
                        imagePath: widget.unit.imagePath,
                        name: widget.unit.name,
                        isPlayerSide: widget.isPlayerSide,
                        avatarClass: widget.unit.avatarClass,
                        flashOpacity: flashOpacity,
                        flashColor: flashColor,
                        networkImageUrl: isAvatarWithImage
                            ? _avatarImageUrl
                            : null,
                        networkImageCacheKey: isAvatarWithImage
                            ? _avatarImageCacheKey
                            : null,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.sm),

                    BossFightInfoCard(
                      name: widget.unit.name,
                      level: widget.unit.level,
                      avatarClass: widget.unit.avatarClass,
                      currentHp: widget.unit.currentHp,
                      maxHp: widget.unit.maxHp,
                      hpFraction: fraction,
                      hpBarKey: _hpBarKey,
                      stats: stats,
                    ),
                  ],
                ),

                // Damage numbers overlay - painted last so it's above the portrait and info card in the
                // z-order.
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: IgnorePointer(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        for (final entry in damageEntries)
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            height: 36,
                            child: Center(
                              child: AnimatedDamageText(
                                key: ValueKey(entry.id),
                                info: entry.info,
                                onComplete: () => removeDamageEntry(entry.id),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
