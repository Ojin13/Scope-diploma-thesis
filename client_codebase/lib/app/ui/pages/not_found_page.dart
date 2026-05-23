import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();
    final backgroundColor = appColors!.getColor(AppColorType.backgroundColor);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: AppText.body(
            message,
            textAlign: TextAlign.center,
            colorType: AppColorType.textDark,
          ),
        ),
      ),
    );
  }
}
