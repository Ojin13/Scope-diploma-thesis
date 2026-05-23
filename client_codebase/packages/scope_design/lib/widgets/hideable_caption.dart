import 'package:flutter/material.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HideableCaption extends StatelessWidget {
  const HideableCaption({
    required this.isVisible,
    required this.caption,
    super.key,
  });

  final bool isVisible;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      child: SizedBox(
        height: isVisible ? AppSpacing.mdx : 0,
        child: AnimatedOpacity(
          opacity: isVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: Padding(
            padding: const EdgeInsets.only(left: AppSpacing.sm),
            child: AppText.small(caption),
          ),
        ),
      ),
    );
  }
}
