import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_design/scope_design.dart';

class DemonHeroImage extends StatelessWidget {
  const DemonHeroImage({
    required this.categoryType,
    super.key,
    this.height = 300,
  });

  final HabitCategoryType categoryType;
  final double height;

  @override
  Widget build(BuildContext context) {
    final demonImagePath = SoldierStatsService.getDemonImagePath(categoryType);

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
              assetPath: 'lib/app/assets/images/dungeon/dungeon_creepy.png',
              fit: BoxFit.fill,
              height: height,
              width: double.infinity,
            ),
          ),
          AppImage.asset(
                assetPath: demonImagePath,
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
