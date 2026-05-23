import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';

class ProjectileImageCache {
  ui.Image? _meleeImage;
  ui.Image? _magicImage;
  ui.Image? _arrowImage;
  ui.Image? _clawsImage;

  bool get isLoaded =>
      _meleeImage != null &&
      _magicImage != null &&
      _arrowImage != null &&
      _clawsImage != null;

  Future<void> loadAll() async {
    if (isLoaded) {
      return;
    }
    final results = await Future.wait([
      _loadImage('lib/app/assets/images/projectiles/melee_projectile.png'),
      _loadImage('lib/app/assets/images/projectiles/magic_projectile.png'),
      _loadImage('lib/app/assets/images/projectiles/arrow_projectile.png'),
      _loadImage('lib/app/assets/images/projectiles/claws_projectile.png'),
    ]);
    _meleeImage = results[0];
    _magicImage = results[1];
    _arrowImage = results[2];
    _clawsImage = results[3];
  }

  // Returns the pre-loaded image for the given type, or null if images have not finished
  // loading yet.
  ui.Image? imageFor(ProjectileType type) {
    return switch (type) {
      ProjectileType.meleeProjectile => _meleeImage,
      ProjectileType.magicProjectile => _magicImage,
      ProjectileType.arrowProjectile => _arrowImage,
      ProjectileType.clawsProjectile => _clawsImage,
    };
  }

  void dispose() {
    _meleeImage?.dispose();
    _magicImage?.dispose();
    _arrowImage?.dispose();
    _clawsImage?.dispose();
  }

  Future<ui.Image> _loadImage(String assetPath) async {
    final data = await rootBundle.load(assetPath);
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    return frame.image;
  }
}
