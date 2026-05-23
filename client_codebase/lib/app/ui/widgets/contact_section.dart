import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/services/mail_launcher.dart';
import 'package:scope/features/settings/presentation/global_bloc/settings_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({this.titleNote, super.key});

  final String? titleNote;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsBlocState>(
      buildWhen: (prev, curr) => prev.appConfig != curr.appConfig,
      builder: (context, state) {
        final appConfig = state.appConfig;
        if (appConfig == null) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  const AppIcon(
                    icon: Icons.mail_outline_rounded,
                    color: AppColorType.primary,
                    size: AppSpacing.md,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  AppText.body(
                    'Contact us',
                    boldText: true,
                    colorType: AppColorType.textLight,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            if (titleNote != null) ...[
              AppText.body(
                titleNote,
                colorType: AppColorType.textLight,
              ),
              const SizedBox(height: AppSpacing.md),
            ],

            MenuItemCard(
              icon: Icons.discord,
              title: 'Join us on Discord',
              showChevron: false,
              onTap: () => launchUrl(Uri.parse(appConfig.discordUrl)),
            ),
            const SizedBox(height: AppSpacing.sm),
            MenuItemCard(
              icon: Icons.language,
              title: appConfig.websiteUrl.replaceFirst('https://', ''),
              showChevron: false,
              onTap: () => launchUrl(Uri.parse(appConfig.websiteUrl)),
            ),
            const SizedBox(height: AppSpacing.sm),
            MenuItemCard(
              icon: Icons.email_outlined,
              title: appConfig.contactEmail,
              showChevron: false,
              onTap: () => launchEmailOrCopy(
                email: appConfig.contactEmail,
                mounted: context.mounted,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            MenuItemCard(
              icon: CupertinoIcons.photo_camera,
              title: 'Follow us on Instagram',
              showChevron: false,
              onTap: () => launchUrl(Uri.parse(appConfig.instagramUrl)),
            ),
            const SizedBox(height: AppSpacing.sm),
            MenuItemCard(
              icon: Icons.question_answer,
              title: 'Usage Guide',
              showChevron: false,
              onTap: () => launchUrl(Uri.parse(appConfig.usageGuideUrl)),
            ),
          ],
        );
      },
    );
  }
}
