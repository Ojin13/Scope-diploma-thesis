import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_design/scope_design.dart';

class RemoveItemConfirmModal {
  static Future<bool> show({
    required BuildContext context,
    required String itemName,
    String? title,
    String? message,
    String? confirmLabel,
  }) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: title ?? 'Remove item?',
        content: AppText.body(
          message ?? 'Remove 1x $itemName from inventory?',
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
            text: confirmLabel ?? 'Remove',
            boldText: true,
            onPressed: () {
              context.pop(true);
            },
          ),
        ],
      ),
    );

    return confirmed ?? false;
  }
}
