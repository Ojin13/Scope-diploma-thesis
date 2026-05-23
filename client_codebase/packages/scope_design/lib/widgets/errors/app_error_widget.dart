import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text.dart';

// Replaces Flutter's default error screen with a friendlier one.
// Shows a short message plus an expandable panel with the raw details.
// In debug mode the panel starts expanded.
class AppErrorWidget extends StatefulWidget {
  const AppErrorWidget({
    required this.errorDetails,
    super.key,
  });

  final FlutterErrorDetails errorDetails;

  @override
  State<AppErrorWidget> createState() => _AppErrorWidgetState();
}

class _AppErrorWidgetState extends State<AppErrorWidget> {
  late bool _isExpanded = kDebugMode;

  String get _errorDetailsString {
    final exception = widget.errorDetails.exceptionAsString();
    final stack = widget.errorDetails.stack;
    if (stack != null) {
      return '$exception\n\n$stack';
    }
    return exception;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(
            icon: Icons.error_outline,
            size: 48,
            color: AppColorType.errorLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.body(
            'Something went wrong',
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          GestureDetector(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText.small(
                  _isExpanded ? 'Hide details' : 'Show details',
                  colorType: AppColorType.textDark,
                ),
                const SizedBox(width: AppSpacing.xs),
                AppIcon(
                  icon: _isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 16,
                  color: AppColorType.textDark,
                ),
              ],
            ),
          ),
          if (_isExpanded) ...[
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 150,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    AppText.mini(
                      textAlign: TextAlign.center,
                      _errorDetailsString,
                      colorType: AppColorType.textDark,
                    ),

                    TextButton(
                      onPressed: () {
                        final detailsString = _errorDetailsString;
                        Clipboard.setData(ClipboardData(text: detailsString));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Error details copied to clipboard'),
                          ),
                        );
                      },
                      child: const Text('Copy details'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
