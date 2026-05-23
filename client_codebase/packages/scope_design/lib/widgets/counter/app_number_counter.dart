import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:flutter/material.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class AppNumberCounter extends StatelessWidget {
  const AppNumberCounter({
    required this.value,
    super.key,
    this.textStyle,
    this.duration,
  });
  final int value;
  final TextStyle? textStyle;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    return AnimatedFlipCounter(
      value: value,
      textStyle: textStyle ?? AppTextStyles.body,
      duration: duration ?? const Duration(milliseconds: 250),
    );
  }
}
