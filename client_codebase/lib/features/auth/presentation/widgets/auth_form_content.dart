import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/auth/presentation/utils/password_validators.dart';
import 'package:scope/features/auth/presentation/widgets/social_sign_in_button.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

enum AuthFormMode { register, login }

class AuthFormContent extends StatefulWidget {
  const AuthFormContent({
    super.key,
    this.initialMode = AuthFormMode.register,
    this.onForgotPassword,
  });

  final AuthFormMode initialMode;
  final VoidCallback? onForgotPassword;

  @override
  State<AuthFormContent> createState() => _AuthFormContentState();
}

class _AuthFormContentState extends State<AuthFormContent> {
  static const String _usernameKey = 'username';
  static const String _emailKey = 'email';
  static const String _passwordKey = 'password';
  static const String _confirmPasswordKey = 'confirmPassword';

  late AuthFormMode _currentMode;
  late FormGroup _form;

  @override
  void initState() {
    super.initState();
    _currentMode = widget.initialMode;
    _form = _createForm(_currentMode);
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  FormGroup _createForm(AuthFormMode mode) {
    return FormGroup(
      {
        if (mode == AuthFormMode.register)
          _usernameKey: FormControl<String>(
            validators: [Validators.required],
          ),
        _emailKey: FormControl<String>(
          validators: [Validators.required, Validators.email],
        ),
        _passwordKey: FormControl<String>(
          validators: [
            Validators.required,
            if (mode == AuthFormMode.register) ...[
              Validators.minLength(6),
              PasswordValidators.mustContainUppercase,
              PasswordValidators.mustContainDigit,
            ],
          ],
        ),
        if (mode == AuthFormMode.register)
          _confirmPasswordKey: FormControl<String>(
            validators: [Validators.required],
          ),
      },
      validators: [
        if (mode == AuthFormMode.register)
          Validators.mustMatch(_passwordKey, _confirmPasswordKey),
      ],
    );
  }

  void _toggleMode() {
    setState(() {
      _form.dispose();
      _currentMode = _currentMode == AuthFormMode.register
          ? AuthFormMode.login
          : AuthFormMode.register;
      _form = _createForm(_currentMode);
    });
  }

  void _handleSubmit() {
    _form.markAllAsTouched();
    if (!_form.valid) {
      return;
    }

    final email = (_form.control(_emailKey).value as String).trim();
    final password = _form.control(_passwordKey).value as String;

    if (_currentMode == AuthFormMode.register) {
      final username = (_form.control(_usernameKey).value as String).trim();
      context.read<AuthBloc>().add(
        AuthBlocEvent.registerWithEmail(
          UserRegistrationDto(
            userName: username,
            email: email,
            password: password,
          ),
        ),
      );
    } else {
      context.read<AuthBloc>().add(
        AuthBlocEvent.logiWithEmail(
          LoginDto(email: email, password: password),
        ),
      );
    }
  }

  bool get _isRegister => _currentMode == AuthFormMode.register;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        key: ValueKey(_currentMode),
        children: [
          FadingEdge(
            fadeStart: false,
            isVertical: true,
            fadeFraction: 0.15,
            child: Image.asset(
              'lib/app/assets/images/landscape_login.png',
              width: double.infinity,
              fit: BoxFit.fitWidth,
            ),
          ).animate().fade(duration: 300.ms),

          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.lg),

                  AppText.title(
                    _isRegister ? 'Create your account' : 'Welcome back',
                    textAlign: TextAlign.center,
                    noPadding: true,
                  ).animate().fade(delay: 100.ms, duration: 300.ms),

                  const SizedBox(height: AppSpacing.sm),

                  AppText.medium(
                    _isRegister
                        ? 'Save your progress and unlock all features'
                        : 'Sign in to continue your journey',
                    textAlign: TextAlign.center,
                    colorType: AppColorType.textLight,
                    noPadding: true,
                  ).animate().fade(delay: 200.ms, duration: 300.ms),

                  const SizedBox(height: AppSpacing.mdx),

                  AppContainer(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: ReactiveForm(
                      formGroup: _form,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (_isRegister) ...[
                            ReactiveAppTextField(
                              formControlName: _usernameKey,
                              labelText: 'Username',
                              validationMessages: {
                                ValidationMessage.required: (_) =>
                                    'Please enter your username',
                              },
                            ),
                            const SizedBox(height: AppSpacing.smx),
                          ],
                          ReactiveAppTextField(
                            formControlName: _emailKey,
                            labelText: 'Email',
                            validationMessages: {
                              ValidationMessage.required: (_) =>
                                  'Please enter your email',
                              ValidationMessage.email: (_) =>
                                  'Please enter a valid email',
                            },
                          ),
                          const SizedBox(height: AppSpacing.smx),
                          ReactiveAppTextField(
                            formControlName: _passwordKey,
                            labelText: 'Password',
                            obscureText: true,
                            validationMessages: {
                              ValidationMessage.required: (_) =>
                                  'Please enter a password',
                              ...PasswordValidators.validationMessages,
                            },
                          ),
                          if (_isRegister) ...[
                            const SizedBox(height: AppSpacing.smx),
                            ReactiveAppTextField(
                              formControlName: _confirmPasswordKey,
                              labelText: 'Confirm Password',
                              obscureText: true,
                              validationMessages: {
                                ValidationMessage.required: (_) =>
                                    'Please confirm your password',
                                ValidationMessage.mustMatch: (_) =>
                                    'Passwords do not match',
                              },
                            ),
                          ],

                          const SizedBox(height: AppSpacing.mdx),
                          BlocBuilder<AuthBloc, AuthBlocState>(
                            buildWhen: (prev, curr) =>
                                prev.isAuthenticating != curr.isAuthenticating,
                            builder: (context, authState) {
                              return ReactiveFormConsumer(
                                builder: (context, form, child) {
                                  return AppButton.largePrimary(
                                    text: _isRegister
                                        ? 'Create Account'
                                        : 'Log In',
                                    onPressed: _handleSubmit,
                                    fullWidth: true,
                                    icon: Icons.arrow_forward_rounded,
                                    iconOnRight: true,
                                    isLoading: authState.isAuthenticating,
                                    disabled: authState.isAuthenticating,
                                  );
                                },
                              );
                            },
                          ),

                          if (!_isRegister && widget.onForgotPassword != null)
                            AppButton.text(
                              text: 'Forgot password?',
                              onPressed: widget.onForgotPassword!,
                              textColor: AppColorType.primary,
                            ),
                        ],
                      ),
                    ).animate().fade(delay: 300.ms, duration: 300.ms),
                  ),

                  const SizedBox(height: AppSpacing.md),

                  _buildOrDivider(
                    context,
                  ).animate().fade(delay: 400.ms, duration: 300.ms),

                  const SizedBox(height: AppSpacing.sm),

                  BlocBuilder<AuthBloc, AuthBlocState>(
                    buildWhen: (prev, curr) =>
                        prev.isAuthenticating != curr.isAuthenticating,
                    builder: (context, authState) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (Platform.isIOS) ...[
                            const SizedBox(height: AppSpacing.smx),
                            SignInWithAppleButton(
                              style: SignInWithAppleButtonStyle.white,
                              onPressed: () {
                                context.read<AuthBloc>().add(
                                  const AuthBlocEvent.signInWithApple(),
                                );
                              },
                            ),

                            const SizedBox(
                              height: AppSpacing.smx,
                            ),
                          ],
                          GoogleSignInButton(
                            disabled: authState.isAuthenticating,
                            onPressed: () {
                              context.read<AuthBloc>().add(
                                const AuthBlocEvent.signInWithGoogle(),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  ).animate().fade(delay: 500.ms, duration: 300.ms),

                  const SizedBox(height: AppSpacing.md),

                  AppButton.text(
                    text: _isRegister
                        ? 'Already have an account? Log in'
                        : 'Register with email and password',
                    onPressed: _toggleMode,
                    icon: Icons.chevron_right_rounded,
                    textColor: AppColorType.textLight,
                  ).animate().fade(delay: 600.ms, duration: 300.ms),

                  /*
                  BlocBuilder<AuthBloc, AuthBlocState>(
                    buildWhen: (prev, curr) =>
                        prev.isAuthenticating != curr.isAuthenticating,
                    builder: (context, authState) {
                      return AppButton.text(
                        text: 'Continue without an account',
                        icon: Icons.chevron_right_rounded,
                        disabled: authState.isAuthenticating,
                        onPressed: () {
                          context.read<AuthBloc>().add(
                            const AuthBlocEvent.signInAnonymously(),
                          );
                        },
                        textColor: AppColorType.textLight,
                      );
                    },
                  ).animate().fade(delay: 800.ms, duration: 300.ms),
                   */
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrDivider(BuildContext context) {
    final dividerColor = Theme.of(
      context,
    ).extension<AppColors>()!.getColor(AppColorType.textDark);

    return Row(
      children: [
        Expanded(child: Divider(color: dividerColor)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: AppText.medium(
            'OR',
            colorType: AppColorType.textLight,
            noPadding: true,
          ),
        ),
        Expanded(child: Divider(color: dividerColor)),
      ],
    );
  }
}
