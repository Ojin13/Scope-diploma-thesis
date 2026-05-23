import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/pages/change_password_page/cubit/change_password_cubit.dart';
import 'package:scope/features/auth/presentation/widgets/change_password_form.dart';
import 'package:scope_core/layers/domain/services/auth_facade.dart';
import 'package:scope_design/scope_design.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChangePasswordCubit(
        getIt<AuthFacade>().changePasswordUseCase,
      ),
      child: PageRoot(
        title: 'Change Password',
        body: SingleChildScrollView(
          padding: const EdgeInsets.only(
            top: AppSpacing.smx,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppText.medium(
                'Enter your current password and choose a new one.',
                colorType: AppColorType.textLight,
                noPadding: true,
              ),
              const SizedBox(height: AppSpacing.md),
              const ChangePasswordForm(),
            ],
          ),
        ),
      ),
    );
  }
}
