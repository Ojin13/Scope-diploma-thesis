import 'package:flutter/material.dart';
import 'package:scope_design/constants/app_breakpoints.dart';
import 'package:scope_design/scope_design.dart';

class BaseModal extends StatelessWidget {
  const BaseModal({
    super.key,
    this.title,
    this.content,
    this.actions,
    this.showCloseButton = true,
    this.showCloseTopIcon = false,
    this.centerTitle = false,
  });
  final String? title;
  final Widget? content;
  final List<AppButton>? actions;
  final bool showCloseButton;
  final bool showCloseTopIcon;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();
    final backgroundColor = appColors!.getColor(AppColorType.containerDark);

    return Dialog(
      backgroundColor: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.baseRadius),
      ),
      insetPadding: const EdgeInsets.all(AppSpacing.md),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: Breakpoints.maxDialogWidth),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null || showCloseTopIcon) ...[
                  _buildHeader(context),
                ],
                if (content != null) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: content,
                  ),
                ],
                _buildActions(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (showCloseButton) ...[
            AppButton.text(
              text: 'Close',
              onPressed: () {
                Navigator.of(context).pop(false);
              },
            ),
          ],
          if (actions != null) ...actions!,
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: centerTitle
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        if (title != null) ...[
          if (centerTitle)
            AppText.title(title)
          else
            Expanded(child: AppText.title(title)),
        ],

        if (showCloseTopIcon) ...[
          if (title == null || centerTitle) ...[const Spacer()],
          AppIconButton(
            icon: Icons.close,
            iconColor: AppColorType.textDark,
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ],
    );
  }
}
