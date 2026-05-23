import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';

// Fades the edges of a child. By default it fades to transparent.
// Pass fadeStartColor or fadeEndColor to fade into a solid color instead,
// useful when the child sits on a known background.
class FadingEdge extends StatelessWidget {
  const FadingEdge({
    required this.child,
    super.key,
    this.fadeStart = true,
    this.fadeEnd = true,
    this.isVertical = false,
    this.fadeFraction = 0.03,
    this.fadeStartColor,
    this.fadeEndColor,
  });

  final Widget child;

  final bool fadeStart;

  final bool fadeEnd;

  // False means horizontal (left/right) fade.
  final bool isVertical;

  // 0.0 to 0.5, the share of width or height that fades on each edge.
  final double fadeFraction;

  // When set, the start edge fades into this color instead of transparent.
  // Switches the widget to overlay-based fade.
  final AppColorType? fadeStartColor;

  // Same as fadeStartColor but for the end edge.
  final AppColorType? fadeEndColor;

  @override
  Widget build(BuildContext context) {
    if (!fadeStart && !fadeEnd) {
      return child;
    }

    final startStop = fadeFraction.clamp(0.0, 0.5);
    final endStop = (1.0 - fadeFraction).clamp(0.5, 1.0);

    // Paint a gradient on top so edges blend into a solid color.
    if (fadeStartColor != null || fadeEndColor != null) {
      final appColors = Theme.of(context).extension<AppColors>();
      final startColor = (fadeStart && fadeStartColor != null)
          ? (appColors?.getColor(fadeStartColor!) ?? Colors.transparent)
          : Colors.transparent;
      final endColor = (fadeEnd && fadeEndColor != null)
          ? (appColors?.getColor(fadeEndColor!) ?? Colors.transparent)
          : Colors.transparent;

      return Stack(
        fit: StackFit.passthrough,
        children: [
          child,
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: isVertical
                        ? Alignment.topCenter
                        : Alignment.centerLeft,
                    end: isVertical
                        ? Alignment.bottomCenter
                        : Alignment.centerRight,
                    colors: [
                      startColor,
                      Colors.transparent,
                      Colors.transparent,
                      endColor,
                    ],
                    stops: [0.0, startStop, endStop, 1.0],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return LinearGradient(
          begin: isVertical ? Alignment.topCenter : Alignment.centerLeft,
          end: isVertical ? Alignment.bottomCenter : Alignment.centerRight,
          colors: [
            if (fadeStart) Colors.transparent else Colors.black,
            Colors.black,
            Colors.black,
            if (fadeEnd) Colors.transparent else Colors.black,
          ],
          stops: [0.0, startStop, endStop, 1.0],
        ).createShader(bounds);
      },
      blendMode: BlendMode.dstIn,
      child: child,
    );
  }
}
