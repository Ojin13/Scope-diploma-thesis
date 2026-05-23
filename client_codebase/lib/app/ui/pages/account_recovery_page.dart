import 'package:flutter/material.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_design/scope_design.dart';

// Shown when authed with Firebase but no local user row yet. Initial sync
// usually lands within seconds; otherwise AuthBloc signs the user out on
// the stale-state debounce. Manual sign-out is the escape hatch.
class AccountRecoveryPage extends StatelessWidget {
  const AccountRecoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Restoring your account',
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppLoader(size: LoaderSize.large),
              const SizedBox(height: AppSpacing.lg),
              AppText.title(
                'Restoring your account',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              AppText.body(
                'Hang tight while we pull your data from the cloud. '
                'This usually takes a few seconds.',
                textAlign: TextAlign.center,
                colorType: AppColorType.textLight,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton.largePrimary(
                text: 'Sign Out',
                fullWidth: true,
                onPressed: () {
                  getIt<AuthBloc>().add(const AuthBlocEvent.signOut());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
