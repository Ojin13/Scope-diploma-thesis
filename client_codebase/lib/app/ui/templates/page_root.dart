import 'package:flutter/material.dart';
import 'package:scope/app/ui/templates/base_app_bar.dart';
import 'package:scope/app/ui/templates/small_app_bar.dart';
import 'package:scope/app/ui/templates/transparent_appbar.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';

class PageRoot extends StatelessWidget {
  const PageRoot({
    required this.body,
    super.key,
    this.title,
    this.customAppBarTitle,
    this.actions,
    this.includePadding = true,
    this.actionButton,
    this.smallAppBar = false,
    this.showCancelIcon = false,
    this.smallAppBarSubTitle,
    this.transparentAppBar = false,
    this.noAppBar = false,
    this.trailingTitleIcon,
    this.appbarBackground,
    this.useCustomBackArrow = false,
  }) : sliverBody = null;

  // Sliver-based body via CustomScrollView. Use for advanced scroll like
  // collapsible SliverAppBar. Include your own SliverAppBar in sliverBody
  // and set noAppBar=true to avoid a duplicate app bar.
  const PageRoot.sliver({
    required this.sliverBody,
    super.key,
    this.title,
    this.customAppBarTitle,
    this.actions,
    this.includePadding = true,
    this.actionButton,
    this.smallAppBar = false,
    this.showCancelIcon = false,
    this.smallAppBarSubTitle,
    this.transparentAppBar = false,
    this.noAppBar = false,
    this.trailingTitleIcon,
    this.appbarBackground,
    this.useCustomBackArrow = false,
  }) : body = const SizedBox.shrink();

  final Widget body;

  // When set, the page uses CustomScrollView instead of body.
  final List<Widget>? sliverBody;
  final String? title;
  final List<Widget>? actions;
  final Widget? customAppBarTitle;
  final bool includePadding;
  final FloatingActionButton? actionButton;
  final bool smallAppBar;
  final bool showCancelIcon;
  final String? smallAppBarSubTitle;
  final bool transparentAppBar;
  final bool noAppBar;
  final IconData? trailingTitleIcon;
  final AppColorType? appbarBackground;
  final bool useCustomBackArrow;

  @override
  Widget build(BuildContext context) {
    final padding = includePadding
        ? const EdgeInsets.symmetric(horizontal: AppSpacing.md)
        : EdgeInsets.zero;

    final Widget resolvedBody;
    if (sliverBody != null) {
      resolvedBody = CustomScrollView(slivers: sliverBody!);
    } else {
      resolvedBody = Padding(padding: padding, child: body);
    }

    return Scaffold(
      backgroundColor: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.backgroundColor),
      extendBodyBehindAppBar: transparentAppBar,
      body: resolvedBody,
      floatingActionButton: actionButton,
      appBar: noAppBar
          ? null
          : (transparentAppBar
                ? TransparentAppbar(
                    title: title ?? '',
                    actions: actions,
                    showCancelIcon: showCancelIcon,
                    useCustomBackArrow: useCustomBackArrow,
                  )
                : (smallAppBar
                      ? SmallAppBar(
                          title: title ?? '',
                          subTitle: smallAppBarSubTitle,
                          actions: actions,
                          showCancelIcon: showCancelIcon,
                          backgroundColorType: appbarBackground,
                          useCustomBackArrow: useCustomBackArrow,
                        )
                      : BaseAppBar(
                          customTitle: customAppBarTitle,
                          title: title ?? '',
                          actions: actions,
                          showCancelIcon: showCancelIcon,
                          trailingTitleIcon: trailingTitleIcon,
                          backgroundColorType: appbarBackground,
                          useCustomBackArrow: useCustomBackArrow,
                        ))),
    );
  }
}
