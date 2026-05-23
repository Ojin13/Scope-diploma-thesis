import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/ui/templates/app_bar_cancel_button.dart';
import 'package:scope/app/ui/templates/custom_back_arrow_button.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class BaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BaseAppBar({
    required this.title,
    super.key,
    this.actions,
    this.showCancelIcon = false,
    this.trailingTitleIcon,
    this.backgroundColorType,
    this.customTitle,
    this.useCustomBackArrow = false,
  });

  final String title;
  final List<Widget>? actions;
  final bool showCancelIcon;
  final IconData? trailingTitleIcon;
  final bool useCustomBackArrow;

  final Widget? customTitle;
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
      title: Row(
        children: [
          Flexible(
            child:
                customTitle ??
                AppText.title(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.fade,
                  softWrap: false,
                ),
          ),
          if (trailingTitleIcon != null) ...[
            const SizedBox(width: AppSpacing.smx),
            AppIcon(icon: trailingTitleIcon!, size: AppSpacing.xl),
          ],
        ],
      ),

      leading: _buildLeading(context),
      centerTitle: false,
      actions: actions,
      // This is sub-optimal solution, fix later
      // titleSpacing: context.canPop() ? 0 : AppSpacing.md,
      // actionsPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
