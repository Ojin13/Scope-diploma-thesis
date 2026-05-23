import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  static const String _emailKey = 'email';

  late final FormGroup _form;
  late final AuthBloc _authBloc;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _emailKey: FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _authBloc = context.read<AuthBloc>();
  }

  @override
  void dispose() {
    _authBloc.add(const AuthBlocEvent.clearPasswordResetStatus());
    _form.dispose();
    super.dispose();
  }

  void _handleSendResetEmail() {
    _form.markAllAsTouched();
    if (!_form.valid) {
      return;
    }

    final dto = PasswordResetDto(
      email: (_form.control(_emailKey).value as String).trim(),
    );

    context.read<AuthBloc>().add(AuthBlocEvent.sendPasswordResetEmail(dto));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthBlocState>(
      buildWhen: (prev, curr) =>
          prev.passwordResetStatus != curr.passwordResetStatus ||
          prev.passwordResetSentToEmail != curr.passwordResetSentToEmail,
      builder: (context, state) {
        if (state.passwordResetStatus == PasswordResetStatus.sent &&
            state.passwordResetSentToEmail != null) {
          return _buildSuccessMessage(state.passwordResetSentToEmail!);
        }

        return _buildForm(
          isLoading: state.passwordResetStatus == PasswordResetStatus.sending,
        );
      },
    );
  }

  Widget _buildSuccessMessage(String email) {
    return Column(
      children: [
        Icon(
          Icons.mark_email_read_rounded,
          size: 64,
          color: Theme.of(
            context,
          ).extension<AppColors>()!.getColor(AppColorType.primary),
        ),
        const SizedBox(height: AppSpacing.md),
        AppText.body(
          'Password reset email sent!',
          textAlign: TextAlign.center,
          boldText: true,
          noPadding: true,
        ),
        const SizedBox(height: AppSpacing.sm),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: AppText.medium(
            'We sent a reset link to $email. '
            'Check your inbox and follow the instructions to reset '
            'your password.',
            textAlign: TextAlign.center,
            colorType: AppColorType.textLight,
            noPadding: true,
          ),
        ),
      ],
    ).animate().fade(duration: 400.ms).slideY(begin: 0.1, duration: 400.ms);
  }

  Widget _buildForm({required bool isLoading}) {
    return ReactiveForm(
      formGroup: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ReactiveAppTextField(
            formControlName: _emailKey,
            labelText: 'Email',
            validationMessages: {
              ValidationMessage.required: (_) => 'Please enter your email',
              ValidationMessage.email: (_) => 'Please enter a valid email',
            },
          ),
          const SizedBox(height: AppSpacing.mdx),
          ReactiveFormConsumer(
            builder: (context, form, child) {
              return AppButton.largePrimary(
                text: 'Send Reset Link',
                onPressed: _handleSendResetEmail,
                fullWidth: true,
                icon: Icons.email_rounded,
                isLoading: isLoading,
                loadingText: 'Sending...',
              );
            },
          ),
        ],
      ),
    );
  }
}
