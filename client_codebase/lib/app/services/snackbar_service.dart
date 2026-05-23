import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/constants/global_keys.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/buttons/app_icon_button.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text.dart';

enum SnackBarType { info, success, warning, error }

@lazySingleton
class SnackBarService {
  const SnackBarService();

  Duration get _showDuration => const Duration(seconds: 2);

  void showSnackBar({
    required String message,
    SnackBarType type = SnackBarType.info,
    void Function()? tryAgainCallback,
    void Function()? undoCallback,
  }) {
    if (message.isEmpty) {
      return;
    }

    // Use addPostFrameCallback to ensure SnackBar is shown after current frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final messengerState = scaffoldMessengerKey.currentState;
      if (messengerState == null || !messengerState.mounted) {
        return;
      }

      // Hide any currently displayed snack-bar before showing a new one
      // This prevents stacking multiple snack-bars on top of each other
      messengerState.hideCurrentSnackBar();

      final snackBar = SnackBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppRadius.baseRadius),
            topRight: Radius.circular(AppRadius.baseRadius),
          ),
        ),
        content: _buildSnackBarBody(
          message: message,
          type: type,
          tryAgainCallback: tryAgainCallback,
          undoCallback: undoCallback,
        ),
        duration: _showDuration,
      );

      messengerState.showSnackBar(snackBar);
    });
  }

  Widget _buildSnackBarBody({
    required String message,
    SnackBarType type = SnackBarType.info,
    void Function()? tryAgainCallback,
    void Function()? undoCallback,
  }) {
    return Builder(
      builder: (context) {
        final iconColorType = switch (type) {
          SnackBarType.info => AppColorType.secondary,
          SnackBarType.success => AppColorType.primary,
          SnackBarType.warning => AppColorType.ternary,
          SnackBarType.error => AppColorType.error,
        };

        return Row(
          children: [
            AppIcon(
              icon: switch (type) {
                SnackBarType.info => Icons.info_outlined,
                SnackBarType.success => Icons.check_rounded,
                SnackBarType.warning => Icons.warning_amber_rounded,
                SnackBarType.error => Icons.error_outline,
              },
              color: iconColorType,
            ),

            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: AppSpacing.md),
                child: AppText.medium(
                  message,
                  colorType: AppColorType.textPrimary,
                  noPadding: true,
                ),
              ),
            ),
            if (tryAgainCallback != null) ...[
              AppButton.smallPrimary(
                text: 'Try Again',
                smallText: true,
                onPressed: () {
                  tryAgainCallback();
                  scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
                },
              ),
            ] else if (undoCallback != null) ...[
              AppButton.smallPrimary(
                text: 'Undo',
                smallText: true,
                onPressed: () {
                  undoCallback();
                  scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
                },
              ),
            ] else ...[
              AppIconButton(
                icon: Icons.close,
                iconColor: AppColorType.textLight,
                size: 20,
                onPressed: () {
                  scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
                },
              ),
            ],
          ],
        );
      },
    );
  }
}
