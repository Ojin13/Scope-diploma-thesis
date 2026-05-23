import 'package:flutter/material.dart';

import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({
    required this.title,
    super.key,
    this.icon,
    this.leadingAction,
    this.trailingAction,
  });

  final IconData? icon;
  final String title;
  final Widget? leadingAction;
  final Widget? trailingAction;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              if (icon != null) ...[AppIcon(icon: icon!)],
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: AppText.body(
                  title,
                  boldText: true,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (trailingAction != null) ...[
                const SizedBox(width: AppSpacing.sm),
                trailingAction!,
              ],
            ],
          ),
        ),

        if (leadingAction != null) ...[
          const SizedBox(width: AppSpacing.sm),
          leadingAction!,
        ],
      ],
    );
  }
}
