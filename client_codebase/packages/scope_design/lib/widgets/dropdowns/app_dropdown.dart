import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class AppDropdown extends StatefulWidget {
  const AppDropdown({
    required this.children,
    this.dropdownTitle,
    this.customTitleWidget,
    super.key,
    this.initiallyExpanded = true,
    this.customLeading,
    this.showArrow = true,
    this.arrowOnLeft = false,
    this.titleColor = AppColorType.textPrimary,
    this.arrowColor = AppColorType.primary,
    this.onExpansionChanged,
    this.leftIcon,
    this.bigTitle = false,
    this.titleLeading,
  }) : assert(
         dropdownTitle != null || customTitleWidget != null,
         'Either dropdownTitle or customTitleWidget must be provided',
       );

  final String? dropdownTitle;
  final Widget? customTitleWidget;
  final List<Widget> children;
  final bool initiallyExpanded;
  final Widget? customLeading;
  final bool showArrow;
  final AppColorType? titleColor;
  final AppColorType? arrowColor;
  final bool arrowOnLeft;
  final bool bigTitle;
  final IconData? leftIcon;
  final Widget? titleLeading;

  final ValueChanged<bool>? onExpansionChanged;

  @override
  State<AppDropdown> createState() => _AppDropdownState();
}

class _AppDropdownState extends State<AppDropdown> {
  bool isExpanded = true;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      dense: true,
      shape: const Border(),
      tilePadding: EdgeInsets.zero,
      childrenPadding: EdgeInsets.zero,
      showTrailingIcon: false,
      title: _buildHeading(),
      initiallyExpanded: widget.initiallyExpanded,
      onExpansionChanged: (expanded) {
        widget.onExpansionChanged?.call(expanded);
        setState(() {
          isExpanded = expanded;
        });
      },
      children: widget.children,
    );
  }

  Widget _buildHeading() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              if (widget.leftIcon != null) ...[
                AppIcon(icon: widget.leftIcon!, color: widget.arrowColor),
                const SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child:
                    widget.customTitleWidget ??
                    AppText.body(
                      widget.dropdownTitle,
                      boldText: true,
                      colorType: widget.titleColor,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      bigBody: widget.bigTitle,
                    ),
              ),
              if (widget.titleLeading != null) ...[widget.titleLeading!],
              if (widget.showArrow && widget.arrowOnLeft) ...[
                const SizedBox(width: AppSpacing.sm),
                _buildAnimatedArrow(),
              ],
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Row(
          children: [
            if (widget.customLeading != null) ...[widget.customLeading!],
            if (widget.showArrow && !widget.arrowOnLeft) ...[
              const SizedBox(width: AppSpacing.sm),
              _buildAnimatedArrow(),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildAnimatedArrow() {
    return AnimatedRotation(
      turns: isExpanded ? 0.25 : 0, // 0.25 = pointing down, 0 = pointing right
      duration: const Duration(milliseconds: 200),
      child: AppIcon(
        icon: Icons.chevron_right_rounded,
        color: widget.arrowColor,
      ),
    );
  }
}
