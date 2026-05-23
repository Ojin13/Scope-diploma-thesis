import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

// Battle status banner (skill-used callout). Fades between the current text and empty via
// AnimatedSwitcher so the banner appears/disappears smoothly without jumping the layout.
class BattleStatusIndicator extends StatelessWidget {
  const BattleStatusIndicator({
    required this.text,
    super.key,
  });

  final String? text;

  @override
  Widget build(BuildContext context) {
    final statusText = text ?? '';
    final hasText = statusText.isNotEmpty;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: !hasText
          ? const SizedBox.shrink(key: ValueKey('battle-status-empty'))
          : Container(
              key: ValueKey('battle-status-$statusText'),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xxs,
              ),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(AppRadius.smallRadius),
              ),
              child: AppText.medium(
                statusText,
                colorType: AppColorType.white,
                textAlign: TextAlign.center,
                boldText: true,
              ),
            ),
    );
  }
}
