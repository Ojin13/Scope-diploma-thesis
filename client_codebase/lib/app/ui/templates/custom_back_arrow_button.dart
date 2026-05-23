import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope_design/scope_design.dart';

class CustomBackArrowButton extends StatelessWidget {
  const CustomBackArrowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => context.pop(),
      icon: Image.asset(
        'lib/app/assets/images/back_arrow.png',
        width: AppSpacing.xxl,
        height: AppSpacing.xxl,
      ),
    );
  }
}
