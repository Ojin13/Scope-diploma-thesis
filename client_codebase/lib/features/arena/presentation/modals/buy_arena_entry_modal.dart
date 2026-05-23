import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/features/arena/domain/usecases/buy_arena_entry_usecase.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_button.dart';
import 'package:scope_design/widgets/modals/base_modal.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class BuyArenaEntryModal {
  // true on confirm, false/null on cancel
  static Future<bool?> show(
    BuildContext context, {
    required int avatarLevel,
  }) async {
    final cost = calculateArenaEntryCost(avatarLevel);
    return showDialog<bool>(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) {
        return BaseModal(
          title: 'Buy Arena Entry',
          content: AppText.body(
            'Spend $cost gold to purchase one additional arena entry?',
            colorType: AppColorType.textDark,
          ),
          actions: [
            AppButton.text(
              text: 'Buy',
              boldText: true,
              onPressed: () {
                dialogContext.pop(true);
              },
            ),
          ],
        );
      },
    );
  }
}
