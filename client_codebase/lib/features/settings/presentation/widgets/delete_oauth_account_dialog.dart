import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_design/scope_design.dart';

// reauth is triggered by the native OAuth popup inside the use-case
class DeleteOAuthAccountDialog extends StatelessWidget {
  const DeleteOAuthAccountDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseModal(
      showCloseButton: false,
      title: 'Delete Account?',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText.body(
            'This will permanently delete your account and all associated '
            'data. This action cannot be undone.',
            colorType: AppColorType.textDark,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.small(
            'You may be asked to verify your identity with your '
            'sign-in provider to confirm this action.',
            colorType: AppColorType.textLight,
          ),
        ],
      ),
      actions: [
        AppButton.text(
          text: 'Cancel',
          onPressed: () => context.pop(),
        ),
        AppButton.text(
          text: 'Delete Account',
          textColor: AppColorType.error,
          boldText: true,
          onPressed: () {
            context.pop();
            context.read<AuthBloc>().add(
              const AuthBlocEvent.deleteAccount(),
            );
          },
        ),
      ],
    );
  }
}
