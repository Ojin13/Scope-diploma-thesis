import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';
import 'package:scope/features/battle/presentation/widgets/battle_letter_fallback.dart';
import 'package:scope_design/scope_design.dart';

const _slotCount = 6;

const _transitionDuration = Duration(milliseconds: 400);

const _pulseDuration = Duration(milliseconds: 1500);

const _activeBaseScale = 1.35;

const _activePulseScale = 0.05;

const _chipSize = 32.0;

const double _chipSpacing = AppSpacing.xs;

class TurnOrderBar extends StatefulWidget {
  const TurnOrderBar({
    required this.timelinePreview,
    required this.units,
    super.key,
  });

  final List<TimelineEntry> timelinePreview;
  final Map<String, BattleUnit> units;

  @override
  State<TurnOrderBar> createState() => _TurnOrderBarState();
}

class _TurnOrderBarState extends State<TurnOrderBar>
    with TickerProviderStateMixin {
  late final AnimationController _transitionController;
  late final CurvedAnimation _transitionCurve;
  late final AnimationController _pulseController;

  List<TimelineEntry> _previousEntries = [];

  List<_CardAnimation> _cardAnimations = [];

  // Whether the very first build has happened (skip animation on mount).
  bool _isFirstBuild = true;

  @override
  void initState() {
    super.initState();

    _transitionController = AnimationController(
      vsync: this,
      duration: _transitionDuration,
    );
    _transitionCurve = CurvedAnimation(
      parent: _transitionController,
      curve: Curves.easeInOut,
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: _pulseDuration,
    )..repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant TurnOrderBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    final oldEntries = _previousEntries;
    final newEntries = _clampedEntries(widget.timelinePreview);

    if (_isFirstBuild) {
      _isFirstBuild = false;
      _cardAnimations = _buildInitialAnimations(newEntries);
      _previousEntries = newEntries;
      return;
    }

    if (_timelineChanged(oldEntries, newEntries)) {
      // If an animation is still running, snap it to the end state before starting a new one. This
      // prevents cards from briefly flashing at intermediate positions during rapid updates (e.g.
      // enemy auto-turns).
      if (_transitionController.isAnimating) {
        _transitionController.value = 1.0;
      }

      _cardAnimations = _buildDiffAnimations(oldEntries, newEntries);
      _previousEntries = newEntries;
      _transitionController
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _transitionCurve.dispose();
    _transitionController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  List<TimelineEntry> _clampedEntries(List<TimelineEntry> entries) {
    if (entries.length <= _slotCount) return entries;
    return entries.sublist(0, _slotCount);
  }

  bool _timelineChanged(
    List<TimelineEntry> oldList,
    List<TimelineEntry> newList,
  ) {
    if (oldList.length != newList.length) return true;
    for (var i = 0; i < oldList.length; i++) {
      if (oldList[i].id != newList[i].id) return true;
    }
    return false;
  }

  // Check if non-slot-0 entries shifted left by one position. This detects consecutive
  // same-unit turns: old entries at slots 2+ (excluding the slot-0 unit) appear at slot-1 in
  // the new entries.
  bool _detectLeftShift(
    List<TimelineEntry> oldEntries,
    List<TimelineEntry> newEntries,
  ) {
    final slot0UnitId = oldEntries.first.unitId;
    for (var i = 2; i < oldEntries.length && i - 1 < newEntries.length; i++) {
      final oldEntry = oldEntries[i];
      if (oldEntry.unitId == slot0UnitId) continue;
      if (oldEntry.id == newEntries[i - 1].id) return true;
    }
    return false;
  }

  List<_CardAnimation> _buildInitialAnimations(List<TimelineEntry> entries) {
    return [
      for (var i = 0; i < entries.length; i++)
        _CardAnimation(
          entry: entries[i],
          type: _AnimationType.stable,
          fromSlot: i,
          toSlot: i,
        ),
    ];
  }

  List<_CardAnimation> _buildDiffAnimations(
    List<TimelineEntry> oldEntries,
    List<TimelineEntry> newEntries,
  ) {
    final animations = <_CardAnimation>[];

    final newUnitIds = <String>{
      for (final entry in widget.timelinePreview) entry.unitId,
    };

    // Detect whether the slot-0 unit's turn was consumed (it left slot 0) vs a mid-turn reorder
    // (it stayed at slot 0, e.g. after a speed buff). Only apply occurrence-index shifting when
    // the turn was consumed.
    final slot0UnitId = oldEntries.isNotEmpty ? oldEntries.first.unitId : null;
    final newSlot0UnitId = newEntries.isNotEmpty
        ? newEntries.first.unitId
        : null;

    final slot0OccurrenceCount = slot0UnitId != null
        ? oldEntries.where((e) => e.unitId == slot0UnitId).length
        : 0;
    final turnConsumed =
        slot0UnitId != null &&
        (slot0UnitId != newSlot0UnitId ||
            (slot0OccurrenceCount > 1 &&
                _detectLeftShift(oldEntries, newEntries)));

    // For the slot-0 unit whose turn was consumed, occurrence indices shift by -1 (old A:1 → new
    // A:0, old A:2 → new A:1, etc.).
    final newByMatchKey = <String, int>{
      for (var i = 0; i < newEntries.length; i++) newEntries[i].id: i,
    };

    String correctedId(TimelineEntry entry, int oldSlot) {
      if (!turnConsumed || entry.unitId != slot0UnitId) return entry.id;
      if (oldSlot == 0) return '';
      final parts = entry.id.split(':');
      final occurrence = int.tryParse(parts.last) ?? 0;
      if (occurrence <= 0) return '';
      return '${parts.first}:${occurrence - 1}';
    }

    for (var i = 0; i < oldEntries.length; i++) {
      final entry = oldEntries[i];
      final matchKey = correctedId(entry, i);
      final newSlot = newByMatchKey[matchKey];

      if (newSlot == null) {
        final isDead = !newUnitIds.contains(entry.unitId);
        animations.add(
          _CardAnimation(
            entry: entry,
            type: isDead ? _AnimationType.death : _AnimationType.exit,
            fromSlot: i,
            toSlot: -1,
          ),
        );
      }
    }

    final oldSlotByNewId = <String, int>{};
    for (var i = 0; i < oldEntries.length; i++) {
      final matchKey = correctedId(oldEntries[i], i);
      if (matchKey.isNotEmpty) {
        oldSlotByNewId[matchKey] = i;
      }
    }

    for (var i = 0; i < newEntries.length; i++) {
      final entry = newEntries[i];
      final oldSlot = oldSlotByNewId[entry.id];

      if (oldSlot != null) {
        // Retained - slide from old position to new.
        animations.add(
          _CardAnimation(
            entry: entry,
            type: oldSlot == i ? _AnimationType.stable : _AnimationType.move,
            fromSlot: oldSlot,
            toSlot: i,
          ),
        );
      } else {
        // New entry - slide+fade from right.
        animations.add(
          _CardAnimation(
            entry: entry,
            type: _AnimationType.enter,
            fromSlot: _slotCount,
            toSlot: i,
          ),
        );
      }
    }

    return animations;
  }

  @override
  Widget build(BuildContext context) {
    if (_isFirstBuild) {
      _isFirstBuild = false;
      final entries = _clampedEntries(widget.timelinePreview);
      _cardAnimations = _buildInitialAnimations(entries);
      _previousEntries = entries;
    }

    if (_cardAnimations.isEmpty) {
      return const SizedBox.shrink();
    }

    const maxScale = _activeBaseScale + _activePulseScale;
    const barHeight = _chipSize * maxScale + 8;

    return AnimatedBuilder(
      animation: Listenable.merge([_transitionController, _pulseController]),
      builder: (context, _) {
        return SizedBox(
          height: barHeight,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final totalWidth = constraints.maxWidth;
              const slotWidth = _chipSize + _chipSpacing;
              const activeExtra = _chipSize * (_activeBaseScale - 1.0);
              const barWidth =
                  slotWidth * _slotCount - _chipSpacing + activeExtra;
              final startX = (totalWidth - barWidth) / 2;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  for (final anim in _cardAnimations)
                    _buildAnimatedCard(anim, startX, slotWidth, barHeight),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildAnimatedCard(
    _CardAnimation anim,
    double startX,
    double slotWidth,
    double barHeight,
  ) {
    final unit = widget.units[anim.entry.unitId];
    if (unit == null) return const SizedBox.shrink();

    final t = _transitionCurve.value;

    const activeExtra = _chipSize * (_activeBaseScale - 1.0) / 2;
    double slotX(int slot) =>
        startX + slot * slotWidth + (slot >= 1 ? activeExtra : 0);

    final fromX = slotX(anim.fromSlot);
    final toX = slotX(anim.toSlot);

    double x;
    double y = 0;
    double opacity;

    switch (anim.type) {
      case _AnimationType.stable:
        x = toX;
        opacity = 1.0;

      case _AnimationType.move:
        x = fromX + (toX - fromX) * t;
        opacity = 1.0;

      case _AnimationType.enter:
        x = fromX + (toX - fromX) * t;
        opacity = t;

      case _AnimationType.exit:
        if (anim.fromSlot == 0) {
          final exitTarget = startX - slotWidth;
          x = fromX + (exitTarget - fromX) * t;
        } else {
          x = fromX;
        }
        opacity = 1.0 - t;

      case _AnimationType.death:
        x = fromX;
        y = -_chipSize * t;
        opacity = 1.0 - t;
    }

    // Slot 0 is always the current turn - scale it up regardless of activeUnitId (which may
    // change mid-animation before the timeline does).
    final isExiting =
        anim.type == _AnimationType.exit || anim.type == _AnimationType.death;
    final isSlotZero = anim.toSlot == 0 && !isExiting;

    // Scale interpolation: cards moving into slot 0 grow from 1.0 → active scale during the
    // transition. Exiting slot-0 cards shrink. Stable slot-0 cards get the pulse oscillation.
    final double scale;
    if (isSlotZero && anim.type == _AnimationType.move) {
      scale = 1.0 + (_activeBaseScale - 1.0) * t;
    } else if (isSlotZero) {
      final pulseT = _pulseController.value;
      scale = _activeBaseScale + _activePulseScale * pulseT;
    } else if (isExiting && anim.fromSlot == 0) {
      scale = _activeBaseScale + (1.0 - _activeBaseScale) * t;
    } else {
      scale = 1.0;
    }

    final double borderOpacity;
    if (isSlotZero && anim.type == _AnimationType.move) {
      borderOpacity = t;
    } else if (isSlotZero) {
      borderOpacity = 1.0;
    } else if (isExiting && anim.fromSlot == 0) {
      borderOpacity = 1.0 - t;
    } else {
      borderOpacity = 0.0;
    }

    final scaledSize = _chipSize * scale;

    final verticalCenter = (barHeight - scaledSize) / 2 + y;

    return Positioned(
      left: x - (scaledSize - _chipSize) / 2,
      top: verticalCenter,
      width: scaledSize,
      height: scaledSize,
      child: Opacity(
        opacity: opacity.clamp(0.0, 1.0),
        child: _TimelineChip(
          unit: unit,
          borderOpacity: borderOpacity,
        ),
      ),
    );
  }
}

class _CardAnimation {
  const _CardAnimation({
    required this.entry,
    required this.type,
    required this.fromSlot,
    required this.toSlot,
  });

  final TimelineEntry entry;
  final _AnimationType type;
  final int fromSlot;
  final int toSlot;
}

enum _AnimationType { stable, move, enter, exit, death }

class _TimelineChip extends StatelessWidget {
  const _TimelineChip({
    required this.unit,
    required this.borderOpacity,
  });

  final BattleUnit unit;
  final double borderOpacity;

  @override
  Widget build(BuildContext context) {
    final isPlayer = unit.isPlayer;
    final appColors = Theme.of(context).extension<AppColors>();
    final borderColor = appColors?.getColor(AppColorType.ternary);

    return Stack(
      children: [
        // Background + content.
        AppContainer(
          backgroundColor: isPlayer
              ? AppColorType.primaryTransparent
              : AppColorType.errorTransparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
            child: unit.imagePath.isNotEmpty
                ? Image.asset(
                    unit.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => BattleLetterFallback(
                      name: unit.name,
                      colorType: isPlayer
                          ? AppColorType.primary
                          : AppColorType.error,
                      textBuilder: (letter, color) => AppText.mini(
                        letter,
                        boldText: true,
                        colorType: color,
                      ),
                    ),
                  )
                : BattleLetterFallback(
                    name: unit.name,
                    colorType: isPlayer
                        ? AppColorType.primary
                        : AppColorType.error,
                    textBuilder: (letter, color) => AppText.mini(
                      letter,
                      boldText: true,
                      colorType: color,
                    ),
                  ),
          ),
        ),
        if (borderOpacity > 0)
          Positioned.fill(
            child: Opacity(
              opacity: borderOpacity.clamp(0.0, 1.0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
                  border: Border.all(
                    color: borderColor ?? Colors.white,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
