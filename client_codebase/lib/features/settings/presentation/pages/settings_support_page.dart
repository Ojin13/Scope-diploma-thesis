import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/app/ui/widgets/contact_section.dart';
import 'package:scope_design/scope_design.dart';

class SettingsSupportPage extends StatelessWidget {
  const SettingsSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Support and contact',
      body: SingleChildScrollView(
        padding: const EdgeInsetsGeometry.only(top: AppSpacing.smx),
        child: Column(
          children: [
            MenuItemCard(
              icon: Icons.bug_report,
              title: 'Report a bug or feedback',
              onTap: () {
                const BugReportRoute().push<void>(context);
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            const ContactSection(
              titleNote:
                  'If you have any questions, suggestions, or just want to chat, feel free to reach out to us through the following platforms. You will probably get the fastest response through Discord.',
            ),
          ],
        ),
      ),
    );
  }
}
