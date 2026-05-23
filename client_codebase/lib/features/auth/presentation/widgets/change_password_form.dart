import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/auth/presentation/pages/change_password_page/cubit/change_password_cubit.dart';
import 'package:scope/features/auth/presentation/utils/password_validators.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/change_password_dto.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class ChangePasswordForm extends StatefulWidget {
  const ChangePasswordForm({super.key});

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  static const String _currentPasswordKey = 'currentPassword';
  static const String _newPasswordKey = 'newPassword';
  static const String _confirmPasswordKey = 'confirmPassword';
  static const String _wrongPasswordKey = 'wrongPassword';

  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = FormGroup(
      {
        _currentPasswordKey: FormControl<String>(
          validators: [Validators.required],
        ),
        _newPasswordKey: FormControl<String>(
          validators: PasswordValidators.newPasswordValidators,
        ),
        _confirmPasswordKey: FormControl<String>(
          validators: [Validators.required],
        ),
      },
      validators: [
        Validators.mustMatch(_newPasswordKey, _confirmPasswordKey),
      ],
    );
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    _form.control(_currentPasswordKey).removeError(_wrongPasswordKey);
    _form.markAllAsTouched();
    if (!_form.valid) {
      return;
    }

    final currentPassword = _form.control(_currentPasswordKey).value as String;
    final newPassword = _form.control(_newPasswordKey).value as String;

    final dto = ChangePasswordDto(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );

    context.read<ChangePasswordCubit>().changePassword(dto);
  }

  void _onStatusChanged(BuildContext context, ChangePasswordStatus status) {
    switch (status) {
      case ChangePasswordStatus.success:
        getIt<SnackBarService>().showSnackBar(
          message: 'Password changed successfully.',
          type: SnackBarType.success,
        );
        if (context.canPop()) {
          context.pop();
        }
      case ChangePasswordStatus.failed:
        _form.control(_currentPasswordKey).setErrors({
          _wrongPasswordKey: true,
        });
        _form.control(_currentPasswordKey).markAsTouched();
      case ChangePasswordStatus.idle:
      case ChangePasswordStatus.loading:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChangePasswordCubit, ChangePasswordStatus>(
      listener: _onStatusChanged,
      child: AppContainer(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: ReactiveForm(
          formGroup: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppText.medium('Current password'),
              const SizedBox(height: AppSpacing.xs),
              ReactiveAppTextField(
                formControlName: _currentPasswordKey,
                labelText: 'Current Password',
                obscureText: true,
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      'Please enter your current password',
                  _wrongPasswordKey: (_) => 'Current password is incorrect',
                },
              ),

              const SizedBox(height: AppSpacing.sm),
              AppText.medium('New password'),
              const SizedBox(height: AppSpacing.xs),
              ReactiveAppTextField(
                formControlName: _newPasswordKey,
                labelText: 'New Password',
                obscureText: true,
                validationMessages: PasswordValidators.validationMessages,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppText.medium('New password again'),
              const SizedBox(height: AppSpacing.xs),
              ReactiveAppTextField(
                formControlName: _confirmPasswordKey,
                labelText: 'Confirm New Password',
                obscureText: true,
                validationMessages: {
                  ValidationMessage.required: (_) =>
                      'Please confirm your new password',
                  ValidationMessage.mustMatch: (_) => 'Passwords do not match',
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              BlocBuilder<ChangePasswordCubit, ChangePasswordStatus>(
                builder: (context, status) {
                  final isLoading = status == ChangePasswordStatus.loading;
                  return AppButton.largePrimary(
                    text: 'Change Password',
                    fullWidth: true,
                    onPressed: _handleSubmit,
                    isLoading: isLoading,
                    disabled: isLoading,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
