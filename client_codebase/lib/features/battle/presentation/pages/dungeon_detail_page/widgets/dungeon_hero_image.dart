import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

const String _dungeonImageAsset =
    'lib/app/assets/images/dungeon/dungeon_creepy.png';

class DungeonHeroImage extends StatelessWidget {
  const DungeonHeroImage({super.key});

  @override
  Widget build(BuildContext context) {
    return FadingEdge(
      isVertical: true,
      fadeStart: false,
      fadeFraction: 0.5,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AppImage.asset(
            assetPath: _dungeonImageAsset,
            width: constraints.maxWidth,
            fit: BoxFit.fitWidth,
          );
        },
      ),
    );
  }
}
