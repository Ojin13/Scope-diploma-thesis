import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

// Fallback avatar widget that displays the first letter of a unit's name. Used across battle
// widgets (battlefield squares, timeline chips, boss portraits) when no image is available.
// Customise appearance via colorType and textBuilder.
class BattleLetterFallback extends StatelessWidget {
  const BattleLetterFallback({
    required this.name,
    this.colorType = AppColorType.white,
    this.textBuilder,
    super.key,
  });

  final String name;
  final AppColorType colorType;

  final Widget Function(String letter, AppColorType colorType)? textBuilder;

  @override
  Widget build(BuildContext context) {
    final letter = name.isNotEmpty ? name.substring(0, 1).toUpperCase() : '?';

    return Center(
      child: textBuilder != null
          ? textBuilder!(letter, colorType)
          : AppText.small(letter, colorType: colorType, boldText: true),
    );
  }
}
