import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/notification/domain/usecases/open_notification_settings_usecase.dart';
import 'package:scope_design/scope_design.dart';

class NotificationPermissionDeniedModal extends StatelessWidget {
  const NotificationPermissionDeniedModal._();

  static Future<void> show() async {
    await ModalService.showModal<void>(
      modal: const NotificationPermissionDeniedModal._(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseModal(
      title: 'Notifications Disabled',
      showCloseButton: false,
      content: AppText.body(
        'Notification permission has been denied. To receive habit reminders '
        'and quest alerts, please enable notifications in your device settings.',
        colorType: AppColorType.textDark,
      ),
      actions: [
        AppButton.text(
          text: 'Cancel',
          onPressed: () {
            context.pop();
          },
        ),
        AppButton.largePrimary(
          text: 'Open Settings',
          onPressed: () async {
            await getIt<OpenNotificationSettingsUseCase>()();
          },
        ),
      ],
    );
  }
}
