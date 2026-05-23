import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';

class TendrilOverlay extends StatefulWidget {
  const TendrilOverlay({
    required this.registry,
    super.key,
  });

  final BattleUnitRegistry registry;

  @override
  State<TendrilOverlay> createState() => TendrilOverlayState();
}

class TendrilOverlayState extends State<TendrilOverlay>
    with TickerProviderStateMixin {
  final Map<String, _TendrilVisual> _visuals = {};
  ui.Image? _tendrilImage;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    final data = await rootBundle.load(
      'lib/app/assets/images/projectiles/tendril.png',
    );
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    if (!mounted) {
      frame.image.dispose();
      return;
    }
    setState(() {
      _tendrilImage = frame.image;
    });
  }

  // Spawn a tendril from attackerId toward targetId and animate its extension over
  // extendDuration. Resolves once fully extended; the tendril remains attached (live-tracking
  // both unit positions) until releaseTendril is called for the same attackerId.
  Future<void> attachTendril({
    required String attackerId,
    required String targetId,
    required Duration extendDuration,
  }) async {
    _disposeVisual(attackerId);

    final controller = AnimationController(
      vsync: this,
      duration: extendDuration,
    );

    final visual = _TendrilVisual(
      attackerId: attackerId,
      targetId: targetId,
      controller: controller,
      phase: _TendrilPhase.extending,
    );

    controller.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });

    setState(() {
      _visuals[attackerId] = visual;
    });

    await controller.forward();
    if (!mounted) {
      return;
    }
    setState(() {
      visual.phase = _TendrilPhase.attached;
    });
  }

  Future<void> releaseTendril({
    required String attackerId,
    required Duration retractDuration,
  }) async {
    final visual = _visuals[attackerId];
    if (visual == null) {
      return;
    }

    visual.controller.dispose();
    final retractController = AnimationController(
      vsync: this,
      duration: retractDuration,
    );
    visual
      ..controller = retractController
      ..phase = _TendrilPhase.retracting;

    retractController.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });

    if (mounted) {
      setState(() {});
    }

    await retractController.forward();
    if (!mounted) {
      return;
    }
    _disposeVisual(attackerId);
  }

  // Instantly remove all active tendrils. Used as a defensive cleanup at turn boundaries to
  // guarantee no stale visuals leak across turns even if a release step was missed (e.g. when
  // a skill emitted SkillUsed but no follow-up PositionSwapped because the swap was a no-op).
  void clearAll() {
    if (_visuals.isEmpty) {
      return;
    }
    for (final visual in _visuals.values) {
      visual.controller.dispose();
    }
    _visuals.clear();
    if (mounted) {
      setState(() {});
    }
  }

  void _disposeVisual(String attackerId) {
    final existing = _visuals.remove(attackerId);
    if (existing == null) {
      return;
    }
    existing.controller.dispose();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    for (final visual in _visuals.values) {
      visual.controller.dispose();
    }
    _visuals.clear();
    _tendrilImage?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_visuals.isEmpty) {
      return const SizedBox.expand();
    }

    return SizedBox.expand(
      child: CustomPaint(
        painter: _TendrilPainter(
          visuals: _visuals.values
              .map(
                (v) => _RenderedTendril(
                  attackerId: v.attackerId,
                  targetId: v.targetId,
                  phase: v.phase,
                  progress: v.controller.value,
                ),
              )
              .toList(),
          registry: widget.registry,
          overlayContext: context,
          image: _tendrilImage,
        ),
      ),
    );
  }
}

enum _TendrilPhase { extending, attached, retracting }

class _TendrilVisual {
  _TendrilVisual({
    required this.attackerId,
    required this.targetId,
    required this.controller,
    required this.phase,
  });

  final String attackerId;
  final String targetId;
  AnimationController controller;
  _TendrilPhase phase;
}

class _RenderedTendril {
  const _RenderedTendril({
    required this.attackerId,
    required this.targetId,
    required this.phase,
    required this.progress,
  });

  final String attackerId;
  final String targetId;
  final _TendrilPhase phase;
  final double progress;
}

class _TendrilPainter extends CustomPainter {
  const _TendrilPainter({
    required this.visuals,
    required this.registry,
    required this.overlayContext,
    required this.image,
  });

  final List<_RenderedTendril> visuals;
  final BattleUnitRegistry registry;
  final BuildContext overlayContext;
  final ui.Image? image;

  // Rendered thickness of the tendril in logical pixels. The image is stretched to this height
  // regardless of its source resolution.
  static const double _thickness = 15;

  @override
  void paint(Canvas canvas, Size size) {
    if (image == null) {
      return;
    }
    final renderObject = overlayContext.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return;
    }

    for (final visual in visuals) {
      final fromGlobal = registry.getUnitPosition(visual.attackerId);
      final toGlobal = registry.getUnitPosition(visual.targetId);
      if (fromGlobal == null || toGlobal == null) {
        continue;
      }

      final from = renderObject.globalToLocal(fromGlobal);
      final to = renderObject.globalToLocal(toGlobal);

      final t = visual.progress.clamp(0.0, 1.0);
      final Offset endpoint;
      switch (visual.phase) {
        case _TendrilPhase.extending:
          endpoint = Offset.lerp(from, to, t)!;
        case _TendrilPhase.attached:
          endpoint = to;
        case _TendrilPhase.retracting:
          endpoint = Offset.lerp(to, from, t)!;
      }

      _paintTendril(canvas, from, endpoint);
    }
  }

  void _paintTendril(Canvas canvas, Offset from, Offset endpoint) {
    final dx = endpoint.dx - from.dx;
    final dy = endpoint.dy - from.dy;
    final length = sqrt(dx * dx + dy * dy);
    if (length < 0.5) {
      return;
    }
    final angle = atan2(dy, dx);

    canvas
      ..save()
      ..translate(from.dx, from.dy)
      ..rotate(angle);

    final src = Rect.fromLTWH(
      0,
      0,
      image!.width.toDouble(),
      image!.height.toDouble(),
    );
    final dst = Rect.fromLTWH(0, -_thickness / 2, length, _thickness);
    canvas
      ..drawImageRect(image!, src, dst, Paint())
      ..restore();
  }

  @override
  bool shouldRepaint(_TendrilPainter oldDelegate) => true;
}
