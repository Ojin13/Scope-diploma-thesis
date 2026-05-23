import 'dart:math';

import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

class StatZoneBar extends StatelessWidget {
  const StatZoneBar({required this.statValue, super.key});

  final int statValue;

  static const double _barHeight = 12;
  static const double _markerSize = 8;

  static const List<Color> _zoneColors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.lightGreen,
    Colors.lightBlueAccent,
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth;
        final clampedValue = statValue.clamp(0, 100);
        final markerPosition =
            (clampedValue / 100 * totalWidth) - _markerSize / 2;
        final double clampedMarkerPos = max(
          0,
          min(markerPosition, totalWidth - _markerSize),
        );

        return Column(
          children: [
            SizedBox(
              height: _barHeight + _markerSize + 2,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: _markerSize + 2,
                    left: 0,
                    right: 0,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        AppRadius.smallRadius,
                      ),
                      child: Row(
                        children: List.generate(_zoneColors.length, (index) {
                          return Expanded(
                            child: Container(
                              height: _barHeight,
                              decoration: BoxDecoration(
                                color: _zoneColors[index].withAlpha(150),
                                border: index < _zoneColors.length - 1
                                    ? Border(
                                        right: BorderSide(
                                          color: colors.getColor(
                                            AppColorType.containerDark,
                                          ),
                                        ),
                                      )
                                    : null,
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                  Positioned(
                    left: clampedMarkerPos,
                    top: 0,
                    child: CustomPaint(
                      size: const Size(
                        _markerSize,
                        _markerSize + 2 + _barHeight,
                      ),
                      painter: _MarkerPainter(
                        color: colors.getColor(AppColorType.secondary),
                        barHeight: _barHeight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MarkerPainter extends CustomPainter {
  const _MarkerPainter({required this.color, required this.barHeight});

  final Color color;
  final double barHeight;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final markerWidth = size.width;
    final markerTipY = size.height - barHeight;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(markerWidth, 0)
      ..lineTo(markerWidth / 2, markerTipY)
      ..close();

    canvas.drawPath(path, paint);

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(markerWidth / 2, markerTipY),
      Offset(markerWidth / 2, size.height),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(_MarkerPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
