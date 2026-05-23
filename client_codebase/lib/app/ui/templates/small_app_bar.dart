import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/ui/templates/app_bar_cancel_button.dart';
import 'package:scope/app/ui/templates/custom_back_arrow_button.dart';
import 'package:scope_design/scope_design.dart';

class SmallAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SmallAppBar({
    required this.title,
    super.key,
    this.subTitle,
    this.actions,
    this.showCancelIcon = false,
    this.backgroundColorType,
    this.useCustomBackArrow = false,
  });

  final String title;
  final String? subTitle;
  final List<Widget>? actions;
  final bool showCancelIcon;
  final bool useCustomBackArrow;

  final AppColorType? backgroundColorType;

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
      backgroundColor: Theme.of(context).extension<AppColors>()?.getColor(
        backgroundColorType ?? AppColorType.backgroundColor,
      ),
      scrolledUnderElevation: 0,
      title: Column(
        children: [
          AppText.body(
            title,
            boldText: true,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (subTitle != null) ...[
            AppText.body(
              subTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              colorType: AppColorType.textLight,
            ),
          ],
        ],
      ),
      leading: _buildLeading(context),
      centerTitle: true,
      actions: actions,
      titleSpacing: AppSpacing.md,
      actionsPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
