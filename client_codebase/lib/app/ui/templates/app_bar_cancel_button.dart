import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_icon_button.dart';

class AppBarCancelButton extends StatelessWidget {
  const AppBarCancelButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppIconButton(
      iconColor: AppColorType.textPrimary,
      icon: Icons.close_rounded,
      onPressed: () {
        if (context.canPop()) {
          context.pop();
        }
      },
    );
  }
}
