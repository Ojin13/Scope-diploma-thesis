import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_config.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';
import 'package:scope/features/battle/presentation/animation/projectile_image_cache.dart';

// Overlay widget that renders projectile flight and impact overlays. All projectiles are
// rendered from pre-loaded PNG assets.
class ProjectileOverlay extends StatefulWidget {
  const ProjectileOverlay({super.key});

  @override
  State<ProjectileOverlay> createState() => ProjectileOverlayState();
}

class ProjectileOverlayState extends State<ProjectileOverlay>
    with TickerProviderStateMixin {
  final List<_ProjectileVisual> _visuals = [];
  final ProjectileImageCache _imageCache = ProjectileImageCache();

  @override
  void initState() {
    super.initState();
    _imageCache.loadAll();
  }

  Future<void> fireProjectile({
    required Offset from,
    required Offset to,
    required ProjectileType projectileType,
    required bool isArc,
    bool isInstantOnTarget = false,
    Duration? duration,
  }) async {
    final renderBox = context.findRenderObject();
    final localFrom = renderBox is RenderBox
        ? renderBox.globalToLocal(from)
        : from;
    final localTo = renderBox is RenderBox ? renderBox.globalToLocal(to) : to;

    final controller = AnimationController(
      vsync: this,
      duration: duration ?? BattleAnimationConfig.projectileDuration,
    );

    final completer = Completer<void>();
    late final _ProjectileVisual visual;
    visual = _ProjectileVisual(
      controller: controller,
      data: _ProjectileData(
        from: localFrom,
        to: localTo,
        projectileType: projectileType,
        isArc: isArc,
        isInstantOnTarget: isInstantOnTarget,
      ),
      completer: completer,
    );

    controller
      ..addListener(() {
        if (mounted) {
          setState(() {});
        }
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _removeVisual(visual);
        }
      });

    setState(() {
      _visuals.add(visual);
    });

    await controller.forward();
    await completer.future;
  }

  void _removeVisual(_ProjectileVisual visual) {
    visual.controller.dispose();
    if (mounted) {
      setState(() {
        _visuals.remove(visual);
      });
    } else {
      _visuals.remove(visual);
    }
    if (!visual.completer.isCompleted) {
      visual.completer.complete();
    }
  }

  @override
  void dispose() {
    for (final visual in _visuals) {
      visual.controller.dispose();
      if (!visual.completer.isCompleted) {
        visual.completer.complete();
      }
    }
    _visuals.clear();
    _imageCache.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_visuals.isEmpty) {
      return const SizedBox.expand();
    }

    return SizedBox.expand(
      child: CustomPaint(
        painter: _ProjectilePainter(
          visuals: _visuals
              .map(
                (v) => _RenderedProjectile(
                  data: v.data,
                  progress: v.controller.value,
                ),
              )
              .toList(),
          imageCache: _imageCache,
        ),
      ),
    );
  }
}

class _ProjectileVisual {
  const _ProjectileVisual({
    required this.controller,
    required this.data,
    required this.completer,
  });

  final AnimationController controller;
  final _ProjectileData data;
  final Completer<void> completer;
}

class _RenderedProjectile {
  const _RenderedProjectile({
    required this.data,
    required this.progress,
  });

  final _ProjectileData data;
  final double progress;
}

class _ProjectileData {
  const _ProjectileData({
    required this.from,
    required this.to,
    required this.projectileType,
    required this.isArc,
    required this.isInstantOnTarget,
  });

  final Offset from;
  final Offset to;
  final ProjectileType projectileType;
  final bool isArc;
  final bool isInstantOnTarget;
}

class _ProjectilePainter extends CustomPainter {
  const _ProjectilePainter({
    required this.visuals,
    required this.imageCache,
  });

  final List<_RenderedProjectile> visuals;
  final ProjectileImageCache imageCache;

  @override
  void paint(Canvas canvas, Size size) {
    for (final visual in visuals) {
      final t = visual.progress.clamp(0.0, 1.0);
      _paintProjectile(canvas, visual.data, t);
    }
  }

  void _paintProjectile(Canvas canvas, _ProjectileData data, double t) {
    final image = imageCache.imageFor(data.projectileType);
    if (image == null) {
      return;
    }

    final center = _computePosition(data, t);
    final size = switch (data.projectileType) {
      ProjectileType.meleeProjectile || ProjectileType.arrowProjectile =>
        BattleAnimationConfig.largeImageProjectileSize,
      ProjectileType.clawsProjectile =>
        BattleAnimationConfig.clawsProjectileSize,
      ProjectileType.magicProjectile =>
        BattleAnimationConfig.imageProjectileSize,
    };

    if (data.projectileType == ProjectileType.clawsProjectile) {
      _paintClawsImage(canvas, image, center, t, size);
      return;
    }

    final rotation = _computeRotation(data, t);
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(rotation);
    final imgW = image.width.toDouble();
    final imgH = image.height.toDouble();
    final src = Rect.fromLTWH(0, 0, imgW, imgH);
    final scale = size / max(imgW, imgH);
    final dst = Rect.fromCenter(
      center: Offset.zero,
      width: imgW * scale,
      height: imgH * scale,
    );
    canvas
      ..drawImageRect(image, src, dst, Paint())
      ..restore();
  }

  void _paintClawsImage(
    Canvas canvas,
    ui.Image image,
    Offset center,
    double t,
    double size,
  ) {
    const holdRatio = 0.4;
    final opacity = t < holdRatio
        ? 1.0
        : (1 - ((t - holdRatio) / (1 - holdRatio)));
    canvas
      ..save()
      ..translate(center.dx, center.dy);
    final imgW = image.width.toDouble();
    final imgH = image.height.toDouble();
    final src = Rect.fromLTWH(0, 0, imgW, imgH);
    final scale = size / max(imgW, imgH);
    final dst = Rect.fromCenter(
      center: Offset.zero,
      width: imgW * scale,
      height: imgH * scale,
    );
    final paint = Paint()..color = Color.fromRGBO(255, 255, 255, opacity);
    canvas
      ..drawImageRect(image, src, dst, paint)
      ..restore();
  }

  double _computeRotation(_ProjectileData data, double t) {
    final dx = data.to.dx - data.from.dx;
    final dy = data.to.dy - data.from.dy;
    final directionAngle = atan2(dy, dx) - pi / 2;

    return switch (data.projectileType) {
      ProjectileType.magicProjectile => t * pi * 2,
      ProjectileType.meleeProjectile => _computeSwingRotation(
        directionAngle,
        t,
        dx,
      ),
      ProjectileType.arrowProjectile => _computeArcTangentRotation(
        data,
        t,
        dx,
        dy,
      ),
      ProjectileType.clawsProjectile => 0,
    };
  }

  // Sword swing: stays upright (blade up) and tilts from -30° to +30° to simulate a swinging
  // attack. Direction-aware so "forward" tilt always leans toward the target.
  double _computeSwingRotation(double directionAngle, double t, double dx) {
    const swingAngle = pi / 6; // 30° tilt range
    final tilt = (t * 2 - 1) * swingAngle; // -30° → 0° → +30°
    // Flip tilt direction for R→L travel so "forward" is always toward target.
    return dx >= 0 ? tilt : -tilt;
  }

  double _computeArcTangentRotation(
    _ProjectileData data,
    double t,
    double dx,
    double dy,
  ) {
    final distance = Offset(dx, dy).distance;
    final arcHeight = (distance * 0.18).clamp(20.0, 30.0);
    final tangentY = dy - cos(t * pi) * pi * arcHeight;
    return atan2(tangentY, dx) + pi / 2;
  }

  Offset _computePosition(_ProjectileData data, double t) {
    if (data.isInstantOnTarget) {
      return data.to;
    }

    final lerped = Offset.lerp(data.from, data.to, t)!;
    if (!data.isArc) {
      return lerped;
    }

    final distance = (data.to - data.from).distance;
    final arcHeight = (distance * 0.18).clamp(20.0, 30.0);
    final arcOffset = sin(t * pi) * arcHeight;
    return Offset(lerped.dx, lerped.dy - arcOffset);
  }

  @override
  bool shouldRepaint(_ProjectilePainter oldDelegate) {
    return oldDelegate.visuals != visuals;
  }
}
