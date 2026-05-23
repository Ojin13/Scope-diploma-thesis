import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope_design/scope_design.dart';

class SoldierHeroImage extends StatelessWidget {
  const SoldierHeroImage({
    required this.imagePath,
    super.key,
    this.height = 300,
  });

  final String imagePath;
  final double height;

  @override
  Widget build(BuildContext context) {
    return FadingEdge(
      isVertical: true,
      fadeStart: false,
      fadeFraction: 0.25,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Opacity(
            opacity: 0.5,
            child: AppImage.asset(
              assetPath: 'lib/app/assets/images/goals/goal_background.png',
              fit: BoxFit.fill,
              height: height,
              width: double.infinity,
            ),
          ),
          AppImage.asset(
                assetPath: imagePath,
                width: double.infinity,
                height: height - 20,
                fit: BoxFit.contain,
              )
              .animate()
              .fadeIn(
                duration: 800.ms,
                curve: Curves.easeOut,
              )
              .slideY(
                begin: 0.1,
                end: 0,
                duration: 800.ms,
                curve: Curves.easeOut,
              ),
        ],
      ),
    );
  }
}
