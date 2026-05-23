import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TargetArrowIndicator extends StatelessWidget {
  const TargetArrowIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(
          Icons.arrow_downward_rounded,
          size: 20,
          color: Colors.white,
        )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(begin: 0, end: 6, duration: 600.ms, curve: Curves.easeInOut);
  }
}
