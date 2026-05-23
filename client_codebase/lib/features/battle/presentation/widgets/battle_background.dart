import 'package:flutter/material.dart';

class BattleBackground extends StatelessWidget {
  const BattleBackground({required this.imagePath, super.key});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(imagePath, fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xCC000000),
                Color(0xBB000000),
                Color(0xDD000000),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
