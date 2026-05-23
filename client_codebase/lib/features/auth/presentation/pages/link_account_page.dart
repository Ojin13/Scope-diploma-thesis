import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/auth/presentation/utils/password_validators.dart';
import 'package:scope/features/auth/presentation/widgets/social_sign_in_button.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class LinkAccountPage extends StatefulWidget {
  const LinkAccountPage({super.key});

  @override
  State<LinkAccountPage> createState() => _LinkAccountPageState();
}

class _LinkAccountPageState extends State<LinkAccountPage> {
  late final FormGroup _form;

  static const String _userNameFieldKey = 'userName';
  static const String _emailFieldKey = 'email';
  static const String _passwordFieldKey = 'password';
  static const String _confirmPasswordFieldKey = 'confirmPassword';

  @override
  void initState() {
    super.initState();
    final currentUserName =
        context.read<AuthBloc>().state.currentUser?.userName ?? '';
    _form = FormGroup(
      {
        _userNameFieldKey: FormControl<String>(
          value: currentUserName,
          validators: [Validators.required],
        ),
        _emailFieldKey: FormControl<String>(
          validators: [Validators.required, Validators.email],
        ),
        _passwordFieldKey: FormControl<String>(
          validators: PasswordValidators.newPasswordValidators,
        ),
        _confirmPasswordFieldKey: FormControl<String>(
          validators: [Validators.required],
        ),
      },
      validators: [
        Validators.mustMatch(_passwordFieldKey, _confirmPasswordFieldKey),
      ],
    );
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Link Account',
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          top: AppSpacing.smx,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildWarningBanner(),
            const SizedBox(height: AppSpacing.md),
            _buildForm(),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  Widget _buildWarningBanner() {
    return AppContainer(
      backgroundColor: AppColorType.secondaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppIcon(
                icon: Icons.star_rounded,
                color: AppColorType.secondary,
              ),
              const SizedBox(width: AppSpacing.sm),
              AppText.body(
                'Upgrade your account',
                boldText: true,
                colorType: AppColorType.secondary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText.body(
            'By linking your anonymous account to a permanent one, you will be able to access your data from other devices. You will also unlock all multiplayer features that are disabled for anonymous accounts.',
            colorType: AppColorType.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: ReactiveForm(
        formGroup: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppText.medium('Username'),
            const SizedBox(height: AppSpacing.xs),
            ReactiveAppTextField(
              formControlName: _userNameFieldKey,
              labelText: 'Username',
              maxLines: 1,
              validationMessages: {
                ValidationMessage.required: (_) => 'Username is required',
              },
            ),
            const SizedBox(height: AppSpacing.md),

            AppText.medium('Email address'),
            const SizedBox(height: AppSpacing.xs),
            ReactiveAppTextField(
              formControlName: _emailFieldKey,
              labelText: 'Email',
              maxLines: 1,
              validationMessages: {
                ValidationMessage.required: (_) => 'Email is required',
                ValidationMessage.email: (_) => 'Please enter a valid email',
              },
            ),
            const SizedBox(height: AppSpacing.md),

            AppText.medium('Password'),
            const SizedBox(height: AppSpacing.xs),
            ReactiveAppTextField(
              formControlName: _passwordFieldKey,
              labelText: 'Password',
              maxLines: 1,
              obscureText: true,
              validationMessages: PasswordValidators.validationMessages,
            ),
            const SizedBox(height: AppSpacing.md),

            AppText.medium('Confirm password'),
            const SizedBox(height: AppSpacing.xs),
            ReactiveAppTextField(
              formControlName: _confirmPasswordFieldKey,
              labelText: 'Confirm Password',
              maxLines: 1,
              obscureText: true,
              validationMessages: {
                ValidationMessage.required: (_) =>
                    'Please confirm your password',
                ValidationMessage.mustMatch: (_) => 'Passwords do not match',
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton.largePrimary(
              text: 'Link Email Account',
              fullWidth: true,
              onPressed: _submitForm,
            ),
            const SizedBox(height: AppSpacing.md),
            const _OrDivider(),
            const SizedBox(height: AppSpacing.md),
            if (Platform.isIOS) ...[
              SignInWithAppleButton(
                style: SignInWithAppleButtonStyle.white,
                onPressed: () {
                  context.read<AuthBloc>().add(
                    const AuthBlocEvent.linkAnonymousAccount(LinkWithApple()),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.smx),
            ],
            GoogleSignInButton(
              onPressed: () {
                context.read<AuthBloc>().add(
                  const AuthBlocEvent.linkAnonymousAccount(LinkWithGoogle()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _submitForm() {
    _form.markAllAsTouched();

    if (!_form.valid) {
      return;
    }

    final userName = _form.control(_userNameFieldKey).value as String;
    final email = _form.control(_emailFieldKey).value as String;
    final password = _form.control(_passwordFieldKey).value as String;

    final method = LinkWithEmail(
      email: email.trim(),
      password: password,
      userName: userName.trim(),
    );

    context.read<AuthBloc>().add(AuthBlocEvent.linkAnonymousAccount(method));
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            'OR',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 14,
            ),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
