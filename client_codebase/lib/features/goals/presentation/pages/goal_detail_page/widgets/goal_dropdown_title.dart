import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class GoalDropdownTitle extends StatelessWidget {
  const GoalDropdownTitle({
    required this.primaryText,
    required this.subtitleText,
    super.key,
    this.isCompleted = false,
    this.isPlaceholder = false,
  });

  final String primaryText;
  final String subtitleText;
  final bool isCompleted;
  final bool isPlaceholder;

  @override
  Widget build(BuildContext context) {
    final colorType = isCompleted || isPlaceholder
        ? AppColorType.textLight
        : AppColorType.textPrimary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.small(
          subtitleText,
          colorType: AppColorType.textLight,
          overflow: TextOverflow.ellipsis,
          strikeThrough: isCompleted,
        ),
        AppText.body(
          primaryText,
          colorType: colorType,
          overflow: TextOverflow.ellipsis,
          boldText: true,
          maxLines: 2,
          strikeThrough: isCompleted,
          bigBody: true,
        ),
      ],
    );
  }
}
