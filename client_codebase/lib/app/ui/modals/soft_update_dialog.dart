import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope_core/layers/domain/models/version_check/version_check_result.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_design/scope_design.dart';
import 'package:url_launcher/url_launcher.dart';

class SoftUpdateDialog extends StatelessWidget {
  const SoftUpdateDialog._({required this.result});

  final VersionCheckResult result;

  static Future<void> show(VersionCheckResult result) async {
    await ModalService.showModal<void>(
      modal: SoftUpdateDialog._(result: result),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseModal(
      title: 'Update Available',
      showCloseButton: false,
      content: AppText.body(
        'A new version of the app is available. Please update to get the latest features and improvements.',
        colorType: AppColorType.textDark,
      ),
      actions: [
        AppButton.text(
          text: 'Not Now',
          onPressed: () {
            context.pop();
          },
        ),
        AppButton.largePrimary(
          text: 'Update',
          onPressed: () async {
            final uri = Uri.tryParse(result.storeUrl);
            if (uri == null) {
              LoggerService.logErrorToCrashlytics(
                message: 'Invalid store URL: ${result.storeUrl}',
              );
              return;
            }
            await launchUrl(
              uri,
              mode: LaunchMode.externalApplication,
            );
          },
        ),
      ],
    );
  }
}
