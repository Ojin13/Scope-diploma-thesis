import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/ui/templates/app_bar_cancel_button.dart';
import 'package:scope/app/ui/templates/custom_back_arrow_button.dart';
import 'package:scope_design/scope_design.dart';

class TransparentAppbar extends StatelessWidget implements PreferredSizeWidget {
  const TransparentAppbar({
    required this.title,
    super.key,
    this.actions,
    this.showCancelIcon = false,
    this.useCustomBackArrow = false,
  });

  final String title;
  final List<Widget>? actions;
  final bool showCancelIcon;
  final bool useCustomBackArrow;

  Widget? _buildLeading(BuildContext context) {
    if (showCancelIcon) {
      return const AppBarCancelButton();
    }
    if (useCustomBackArrow && context.canPop()) {
      return const CustomBackArrowButton();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      title: AppText.heading(
        title,
        maxLines: 1,
        overflow: TextOverflow.fade,
        softWrap: false,
      ),
      leading: _buildLeading(context),
      centerTitle: false,
      actions: actions,
      titleSpacing: AppSpacing.md,
      actionsPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
