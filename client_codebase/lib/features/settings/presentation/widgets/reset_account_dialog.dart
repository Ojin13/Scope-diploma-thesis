import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class ResetAccountDialog extends StatefulWidget {
  const ResetAccountDialog({super.key});

  @override
  State<ResetAccountDialog> createState() => _ResetAccountDialogState();
}

class _ResetAccountDialogState extends State<ResetAccountDialog> {
  static const _passwordControl = 'password';

  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _passwordControl: FormControl<String>(
        validators: [Validators.required],
      ),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _handleReset() {
    _form.markAllAsTouched();
    if (!_form.valid) {
      return;
    }

    final password = _form.control(_passwordControl).value as String;
    context.read<AuthBloc>().add(
      AuthBlocEvent.reauthenticateAndResetAccount(password),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthBlocState>(
      listenWhen: (prev, curr) =>
          prev.reauthenticationStatus != curr.reauthenticationStatus,
      listener: (context, state) {
        // nav reset from AppStart.reInitializeApp dismisses this dialog
      },
      buildWhen: (prev, curr) =>
          prev.reauthenticationStatus != curr.reauthenticationStatus,
      builder: (context, state) {
        final isLoading =
            state.reauthenticationStatus == ReauthenticationStatus.loading;
        final isFailed =
            state.reauthenticationStatus == ReauthenticationStatus.failed;

        return ReactiveForm(
          formGroup: _form,
          child: BaseModal(
            showCloseButton: false,
            title: 'Reset Account?',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText.body(
                  'This will delete all your data but keep your account. '
                  'You will start fresh as if you just created a new account.',
                  colorType: AppColorType.textDark,
                ),
                const SizedBox(height: AppSpacing.md),
                AppText.small(
                  'Please enter your password to confirm:',
                  colorType: AppColorType.textLight,
                ),
                const SizedBox(height: AppSpacing.sm),
                AppContainer(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: ReactiveAppTextField(
                    formControlName: _passwordControl,
                    labelText: 'Password',
                    obscureText: true,
                    readOnly: isLoading,
                    onSubmit: _handleReset,
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Password is required',
                    },
                  ),
                ),
                if (isFailed) ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppText.small(
                    'Incorrect password. Please try again.',
                    colorType: AppColorType.error,
                  ),
                ],
              ],
            ),
            actions: [
              AppButton.text(
                text: 'Cancel',
                disabled: isLoading,
                onPressed: () {
                  context.read<AuthBloc>().add(
                    const AuthBlocEvent.clearReauthenticationStatus(),
                  );
                  context.pop();
                },
              ),
              AppButton.text(
                text: isLoading ? 'Resetting...' : 'Reset Account',
                textColor: AppColorType.error,
                boldText: true,
                disabled: isLoading,
                onPressed: _handleReset,
              ),
            ],
          ),
        );
      },
    );
  }
}
