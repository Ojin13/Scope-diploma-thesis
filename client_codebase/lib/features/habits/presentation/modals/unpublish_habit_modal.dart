import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class UnpublishHabitModal {
  static Future<bool> show(BuildContext context) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Unpublish Habit?',
        content: AppText.body(
          'This will remove the habit from the public list. '
          'Users who already have a copy will keep it, but new users '
          "won't be able to find or add this habit.",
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
            text: 'Unpublish',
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
