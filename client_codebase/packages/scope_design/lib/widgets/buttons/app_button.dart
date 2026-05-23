import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class AppButton extends StatelessWidget {
  factory AppButton.largePrimary({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    Key? key,
    bool fullWidth = false,
    bool isLoading = false,
    String? loadingText,
    bool disabled = false,
    bool boldText = true,
    AppColorType? textColor,
    AppColorType? iconColor,
    AppColorType? backgroundColor,
    AppColorType? overlayColor,
    bool tallButton = false,
    bool iconOnRight = false,
    bool showBorder = false,
    AppColorType? borderColor,
    double? borderWidth,
    double? iconSize,
    EdgeInsetsGeometry? iconPadding,
  }) {
    return AppButton._(
      key: key,
      text: text,
      icon: icon,
      fullWidth: fullWidth,
      loading: isLoading,
      loadingText: loadingText,
      disabled: disabled,
      boldText: boldText,
      onPressed: onPressed,
      textColor: textColor ?? AppColorType.primary,
      iconColor: iconColor ?? AppColorType.primary,
      backgroundColor: backgroundColor ?? AppColorType.primaryTransparent,
      overlayColor: overlayColor ?? AppColorType.primaryDeep,
      tallButton: tallButton,
      iconOnRight: iconOnRight,
      showBorder: showBorder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      iconSize: iconSize,
      iconPadding: iconPadding,
    );
  }

  factory AppButton.largeDelete({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    Key? key,
    bool fullWidth = false,
    bool isLoading = false,
    String? loadingText,
    bool disabled = false,
    bool boldText = true,
    AppColorType? textColor,
    AppColorType? iconColor,
    AppColorType? backgroundColor,
    AppColorType? overlayColor,
    bool tallButton = false,
    bool iconOnRight = false,
    bool showBorder = false,
    AppColorType? borderColor,
    double? borderWidth,
    double? iconSize,
    EdgeInsetsGeometry? iconPadding,
  }) {
    return AppButton._(
      key: key,
      text: text,
      icon: icon,
      fullWidth: fullWidth,
      loading: isLoading,
      loadingText: loadingText,
      disabled: disabled,
      boldText: boldText,
      onPressed: onPressed,
      textColor: textColor ?? AppColorType.errorLight,
      iconColor: iconColor ?? AppColorType.errorLight,
      backgroundColor: backgroundColor ?? AppColorType.errorTransparent,
      overlayColor: overlayColor ?? AppColorType.primaryDeep,
      tallButton: tallButton,
      iconOnRight: iconOnRight,
      showBorder: showBorder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      iconSize: iconSize,
      iconPadding: iconPadding,
    );
  }

  factory AppButton.smallPrimary({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    Key? key,
    bool fullWidth = false,
    bool isLoading = false,
    String? loadingText,
    bool disabled = false,
    bool boldText = true,
    AppColorType? textColor,
    AppColorType? iconColor,
    AppColorType? backgroundColor,
    AppColorType? overlayColor,
    bool iconOnRight = false,
    bool smallText = false,
    bool showBorder = false,
    AppColorType? borderColor,
    double? borderWidth,
    double? iconSize,
    EdgeInsetsGeometry? iconPadding,
  }) {
    return AppButton._(
      key: key,
      text: text,
      icon: icon,
      fullWidth: fullWidth,
      loading: isLoading,
      loadingText: loadingText,
      disabled: disabled,
      boldText: boldText,
      onPressed: onPressed,
      textColor: textColor ?? AppColorType.primary,
      iconColor: iconColor ?? AppColorType.primary,
      backgroundColor: backgroundColor ?? AppColorType.primaryTransparent,
      overlayColor: overlayColor ?? AppColorType.primaryDeep,
      isSmallPrimary: true,
      iconOnRight: iconOnRight,
      smallText: smallText,
      showBorder: showBorder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      iconSize: iconSize,
      iconPadding: iconPadding,
    );
  }

  factory AppButton.text({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    Key? key,
    bool fullWidth = false,
    bool isLoading = false,
    String? loadingText,
    bool disabled = false,
    bool boldText = false,
    AppColorType? textColor,
    AppColorType? iconColor,
    bool smallText = false,
    AppColorType? overlayColor,
    bool iconOnRight = false,
    bool showBorder = false,
    AppColorType? borderColor,
    double? borderWidth,
    double? iconSize,
    EdgeInsetsGeometry? iconPadding,
  }) {
    return AppButton._(
      key: key,
      text: text,
      icon: icon,
      fullWidth: fullWidth,
      loading: isLoading,
      loadingText: loadingText,
      disabled: disabled,
      boldText: boldText,
      onPressed: onPressed,
      textColor: textColor ?? AppColorType.primary,
      iconColor: iconColor ?? AppColorType.primary,
      backgroundColor: AppColorType.transparent,
      isTextButton: true,
      smallText: smallText,
      overlayColor: overlayColor ?? AppColorType.primaryDeep,
      iconOnRight: iconOnRight,
      showBorder: showBorder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      iconSize: iconSize,
      iconPadding: iconPadding,
    );
  }

  factory AppButton.fakeInput({
    required String text,
    required VoidCallback onPressed,
    IconData? icon,
    Key? key,
    bool disabled = false,
    bool boldText = false,
    AppColorType? textColor,
    double? iconSize,
    EdgeInsetsGeometry? iconPadding,
  }) {
    return AppButton._(
      key: key,
      text: text,
      icon: icon,
      fullWidth: true,
      disabled: disabled,
      boldText: boldText,
      onPressed: onPressed,
      textColor: textColor ?? AppColorType.textPrimary,
      iconColor: AppColorType.primary,
      backgroundColor: AppColorType.transparent,
      isFakeInputButton: true,
      iconSize: iconSize,
      iconPadding: iconPadding,
    );
  }
  const AppButton._({
    required this.text,
    required this.onPressed,
    super.key,
    this.fullWidth = false,
    this.icon,
    this.loading = false,
    this.loadingText,
    this.boldText = false,
    this.disabled = false,
    this.textColor,
    this.iconColor,
    this.backgroundColor,
    this.isTextButton = false,
    this.smallText = false,
    this.isFakeInputButton = false,
    this.overlayColor,
    this.tallButton = false,
    this.isSmallPrimary = false,
    this.iconOnRight = false,
    this.showBorder = false,
    this.borderColor,
    this.borderWidth,
    this.iconSize,
    this.iconPadding,
  });

  final String text;
  final IconData? icon;
  final bool fullWidth;
  final bool loading;
  final String? loadingText;
  final bool boldText;
  final bool disabled;
  final AppColorType? textColor;
  final AppColorType? iconColor;
  final AppColorType? backgroundColor;
  final AppColorType? overlayColor;
  final VoidCallback onPressed;
  final bool isTextButton;
  final bool smallText;
  final bool isFakeInputButton;
  final bool tallButton;
  final bool isSmallPrimary;
  final bool iconOnRight;
  final bool showBorder;
  final AppColorType? borderColor;
  final double? borderWidth;
  final double? iconSize;
  final EdgeInsetsGeometry? iconPadding;

  @override
  Widget build(BuildContext context) {
    if (isFakeInputButton) {
      return ElevatedButton(
        style: _fakeInputButtonStyle(context),
        onPressed: disabled || loading ? null : onPressed,
        child: _buildContent(context, inputLike: true),
      );
    }

    if (isTextButton) {
      return TextButton(
        onPressed: disabled || loading ? null : onPressed,
        style: _textButtonStyle(context),
        child: _buildContent(context, smallText: smallText),
      );
    }

    if (isSmallPrimary) {
      return ElevatedButton(
        style: _smallElevatedButtonStyle(context),
        onPressed: disabled || loading ? null : onPressed,
        child: _buildContent(context, smallText: smallText),
      );
    }

    return ElevatedButton(
      style: _elevatedButtonStyle(context),
      onPressed: disabled || loading ? null : onPressed,
      child: _buildContent(context),
    );
  }

  Widget _buildContent(
    BuildContext context, {
    bool smallText = false,
    bool inputLike = false,
  }) {
    return Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: inputLike
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.center,
      children: [
        if (loading) ...[
          AppLoader(size: LoaderSize.small, color: textColor),
          if (loadingText != null) ...[
            const SizedBox(width: AppSpacing.md),
            _buildButtonText(context, showLoading: true),
          ],
        ] else ...[
          // Icon on left for regular buttons
          if (!inputLike && !iconOnRight) ...[
            _buildButtonIcon(),
          ],

          _buildButtonText(context, smallText: smallText),

          // Chevron on right for input-like buttons
          if (iconOnRight || inputLike) ...[_buildButtonIcon()],
        ],
      ],
    );
  }

  Widget _buildButtonIcon() {
    if (icon != null || isFakeInputButton) {
      final iconWidget = AppIcon(
        icon: icon ?? Icons.chevron_right_rounded,
        color: disabled ? AppColorType.textDark : iconColor,
        size:
            iconSize ??
            (smallText
                ? 18.0
                : isSmallPrimary
                ? 20
                : 24.0),
      );

      return iconPadding != null
          ? Padding(padding: iconPadding!, child: iconWidget)
          : iconWidget;
    }

    return const SizedBox.shrink();
  }

  Widget _buildButtonText(
    BuildContext context, {
    bool showLoading = false,
    bool smallText = false,
  }) {
    return Flexible(
      child: smallText
          ? AppText.medium(
              showLoading ? (loadingText ?? text) : text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              boldText: boldText,
              colorType: disabled ? AppColorType.textDark : textColor,
            )
          : AppText.body(
              showLoading ? (loadingText ?? text) : text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              boldText: boldText,
              colorType: disabled ? AppColorType.textDark : textColor,
            ),
    );
  }

  ButtonStyle _smallElevatedButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      minimumSize: const Size(0, 35),
      padding: EdgeInsets.only(
        left: iconOnRight ? AppSpacing.sm : AppSpacing.xs,
        right: iconOnRight ? AppSpacing.xs : AppSpacing.sm,
      ),
      visualDensity: VisualDensity.compact,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      backgroundColor: Theme.of(context).extension<AppColors>()?.getColor(
        backgroundColor ?? AppColorType.primaryTransparent,
      ),
      overlayColor: Theme.of(context).extension<AppColors>()?.getColor(
        overlayColor ?? AppColorType.primaryDeep,
      ),
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: showBorder
            ? BorderSide(
                color:
                    Theme.of(context).extension<AppColors>()?.getColor(
                      borderColor ?? AppColorType.primary,
                    ) ??
                    Colors.transparent,
                width: borderWidth ?? 1.0,
              )
            : BorderSide.none,
        borderRadius: BorderRadius.circular(AppRadius.smallRadius),
      ),
      disabledBackgroundColor: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.containerHeader),
    );
  }

  ButtonStyle _elevatedButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: tallButton ? 12 : 0,
      ),
      backgroundColor: Theme.of(context).extension<AppColors>()?.getColor(
        backgroundColor ?? AppColorType.primaryTransparent,
      ),
      overlayColor: Theme.of(context).extension<AppColors>()?.getColor(
        overlayColor ?? AppColorType.primaryDeep,
      ),
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: showBorder
            ? BorderSide(
                color:
                    Theme.of(context).extension<AppColors>()?.getColor(
                      borderColor ?? AppColorType.primary,
                    ) ??
                    Colors.transparent,
                width: borderWidth ?? 1.0,
              )
            : BorderSide.none,
        borderRadius: BorderRadius.circular(AppRadius.smallRadius),
      ),
      disabledBackgroundColor: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.containerHeader),
    );
  }

  ButtonStyle _textButtonStyle(BuildContext context) {
    return TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.smx,
        horizontal: AppSpacing.sm,
      ),
      minimumSize: Size.zero,
      visualDensity: VisualDensity.compact,
      overlayColor: Theme.of(context).extension<AppColors>()?.getColor(
        overlayColor ?? AppColorType.primaryDeep,
      ),
      disabledBackgroundColor: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.transparent),
      // Change border radius
      shape: RoundedRectangleBorder(
        side: showBorder
            ? BorderSide(
                color:
                    Theme.of(context).extension<AppColors>()?.getColor(
                      borderColor ?? AppColorType.primary,
                    ) ??
                    Colors.transparent,
                width: borderWidth ?? 1.0,
              )
            : BorderSide.none,
        borderRadius: BorderRadius.circular(AppRadius.minimumRadius),
      ),
    );
  }

  ButtonStyle _fakeInputButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      minimumSize: const Size(
        double.infinity,
        ElementConstraints.minInputFieldHeight,
      ),
      maximumSize: const Size(
        double.infinity,
        ElementConstraints.minInputFieldHeight,
      ),
      padding: const EdgeInsets.only(
        top: AppSpacing.sm,
        bottom: AppSpacing.sm,
        left: AppSpacing.md,
        right: AppSpacing.sm,
      ),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      backgroundColor: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.inputColor),
      overlayColor: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.textDark),
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.smallRadius),
      ),
      disabledBackgroundColor: Theme.of(
        context,
      ).extension<AppColors>()?.getColor(AppColorType.containerHeader),
    );
  }
}
