import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_design/scope_design.dart';

class ExternalAiWarningModal {
  static Future<bool> show(BuildContext context) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Use external AI analysis?',
        content: AppText.body(
          'This sends your journal headline and content to an external AI provider to score real-life stats. Continue?',
          colorType: AppColorType.textDark,
        ),
        actions: [
          AppButton.text(
            text: 'Cancel',
            onPressed: () => context.pop(false),
          ),
          AppButton.text(
            text: 'Continue',
            boldText: true,
            onPressed: () => context.pop(true),
          ),
        ],
      ),
      customContext: context,
    );

    return confirmed ?? false;
  }
}
