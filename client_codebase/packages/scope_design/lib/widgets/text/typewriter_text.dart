import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

// Fades text in character by character for a wave-like reveal.
class TypewriterText extends StatefulWidget {
  const TypewriterText({
    required this.text,
    super.key,
    this.duration,
    this.delay = Duration.zero,
    this.style,
    this.colorType,
    this.onComplete,
  });

  final String text;

  // Total reveal time. Defaults to text.length times 25ms.
  final Duration? duration;

  // Wait before the animation starts. Handy for page transitions.
  final Duration delay;

  // Defaults to AppTextStyles.title with bold weight.
  final TextStyle? style;

  // Falls back to the style color or textPrimary when null.
  final AppColorType? colorType;

  final VoidCallback? onComplete;

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    final effectiveDuration =
        widget.duration ?? Duration(milliseconds: widget.text.length * 25);
    _controller = AnimationController(
      vsync: this,
      duration: effectiveDuration,
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;
    final baseColor = widget.colorType != null
        ? appColors.getColor(widget.colorType!)
        : appColors.getColor(AppColorType.textPrimary);
    final style = (widget.style ?? AppTextStyles.title).copyWith(
      fontWeight: widget.style?.fontWeight ?? FontWeight.bold,
      color: baseColor,
    );
    final charCount = widget.text.length;

    if (charCount == 0) {
      return const SizedBox.shrink();
    }

    // Each char has its own fade window. They overlap so the wave
    // looks smooth, not one by one.
    const fadeDuration = 0.15;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return RichText(
          text: TextSpan(
            style: style,
            children: [
              for (var i = 0; i < charCount; i++)
                TextSpan(
                  text: widget.text[i],
                  style: TextStyle(
                    color: baseColor.withValues(
                      alpha: _charOpacity(i, charCount, fadeDuration),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  double _charOpacity(int index, int charCount, double fadeDuration) {
    final charStart =
        (1.0 - fadeDuration) * index / (charCount - 1).clamp(1, charCount);
    final charEnd = charStart + fadeDuration;
    final t = _controller.value;

    if (t <= charStart) return 0;
    if (t >= charEnd) return 1;
    return (t - charStart) / fadeDuration;
  }
}
