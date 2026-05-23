import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';

import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/panels/app_container.dart';

class AppContainerDivided extends StatelessWidget {
  const AppContainerDivided({
    required this.items,
    super.key,
    this.compact = false,
    this.showDividers = true,
  });
  final List<Widget> items;
  final bool compact;
  final bool showDividers;
  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }
    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        children: List.generate(items.length * 2 - 1, (index) {
          if (index.isEven) {
            return AppContainer(
              backgroundColor: AppColorType.transparent,
              minHeight: compact ? 0 : ElementConstraints.minInputFieldHeight,
              child: items[index ~/ 2],
            );
          } else if (showDividers) {
            return const Divider(indent: 5, endIndent: 5, height: 12);
          } else {
            return const SizedBox(height: AppSpacing.xs);
          }
        }),
      ),
    );
  }
}
