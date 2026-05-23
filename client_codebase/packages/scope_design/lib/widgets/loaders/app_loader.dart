import 'package:flutter/material.dart';

import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/text/app_text.dart';

enum LoaderSize { small, medium, large }

class AppLoader extends StatelessWidget {
  const AppLoader({
    super.key,
    this.color,
    this.size = LoaderSize.medium,
    this.loadingMessage,
  });
  final AppColorType? color;
  final LoaderSize size;
  final String? loadingMessage;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: loaderSize,
          height: loaderSize,
          child: CircularProgressIndicator(
            strokeWidth: strokeWidth,
            valueColor: AlwaysStoppedAnimation<Color>(
              appColors!.getColor(color ?? AppColorType.primary),
            ),
          ),
        ),
        if (loadingMessage != null) ...[
          const SizedBox(height: AppSpacing.md),
          AppText.body(loadingMessage, textAlign: TextAlign.center),
        ],
      ],
    );
  }

  double get strokeWidth {
    switch (size) {
      case LoaderSize.small:
        return 3;
      case LoaderSize.medium:
        return 5;
      case LoaderSize.large:
        return 8;
    }
  }

  double get loaderSize {
    switch (size) {
      case LoaderSize.small:
        return 16;
      case LoaderSize.medium:
        return 32;
      case LoaderSize.large:
        return 64;
    }
  }
}
