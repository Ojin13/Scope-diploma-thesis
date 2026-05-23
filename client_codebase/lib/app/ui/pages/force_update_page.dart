import 'package:flutter/material.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/version_check_service.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:url_launcher/url_launcher.dart';

class ForceUpdatePage extends StatelessWidget {
  const ForceUpdatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final result = getIt<VersionCheckService>().versionCheckResult;
    final appColors = Theme.of(context).extension<AppColors>();
    final backgroundColor = appColors!.getColor(AppColorType.backgroundColor);

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppIcon(
                  icon: Icons.system_update,
                  size: 80,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppText.heading('Update Required'),
                const SizedBox(height: AppSpacing.md),
                AppText.body(
                  'A new version of the app is available. Please update to continue using the app. Your current version was marked as no longer usable due to critical bugs that were fixed in the new version.',
                  textAlign: TextAlign.center,
                  colorType: AppColorType.textDark,
                ),
                const SizedBox(height: AppSpacing.xl),
                AppButton.largePrimary(
                  text: 'Update Now',
                  fullWidth: true,
                  onPressed: () {
                    if (result != null) {
                      launchUrl(
                        Uri.parse(result.storeUrl),
                        mode: LaunchMode.externalApplication,
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
