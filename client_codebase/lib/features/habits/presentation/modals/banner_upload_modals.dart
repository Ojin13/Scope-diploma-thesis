import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class BannerUploadModal {
  static Future<void> showBannerUploadConfirmationDialog(
    BuildContext context,
    VoidCallback onConfirmed,
  ) async {
    final confirmed = await ModalService.showModal<bool>(
      customContext: context,
      modal: BaseModal(
        showCloseButton: false,
        title: 'Confirm Banner Upload',
        content: AppText.body(
          'Are you sure you want to update the banner image? The old banner will be permanently deleted.',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () {
              context.pop(false);
            },
          ),
          AppButton.text(
            text: 'Upload',
            boldText: true,
            onPressed: () {
              context.pop(true);
            },
          ),
        ],
      ),
    );

    if ((confirmed ?? false) && context.mounted) {
      onConfirmed();
    }
  }
}
