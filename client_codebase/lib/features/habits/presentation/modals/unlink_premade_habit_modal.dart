import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class UnlinkPremadeHabitModal {
  static Future<bool> show(BuildContext context) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        showCloseButton: false,
        title: 'Unlink from Premade Habit?',
        content: AppText.body(
          'This will unlink your habit from the premade habit template. '
          "After unlinking, you'll be able to fully edit all aspects of your habit, "
          'your habit will no longer receive updates from the premade habit, '
          'and the local copy of the premade habit will be removed. '
          'This action cannot be undone.',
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
            text: 'Unlink',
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
