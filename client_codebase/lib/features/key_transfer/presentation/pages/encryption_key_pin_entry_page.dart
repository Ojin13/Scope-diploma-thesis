import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/key_transfer/presentation/bloc/key_transfer_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

// target device: enter the 6-digit PIN from the source
class EncryptionKeyPinEntryPage extends StatefulWidget {
  const EncryptionKeyPinEntryPage({super.key});

  @override
  State<EncryptionKeyPinEntryPage> createState() =>
      _EncryptionKeyPinEntryPageState();
}

class _EncryptionKeyPinEntryPageState extends State<EncryptionKeyPinEntryPage> {
  static const String _pinKey = 'pin';
  static const int _pinLength = 6;
  static final _digitsOnlyRegex = RegExp(r'^\d+$');

  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _pinKey: FormControl<String>(
        validators: [
          Validators.required,
          Validators.minLength(_pinLength),
          Validators.maxLength(_pinLength),
          Validators.pattern(_digitsOnlyRegex),
        ],
      ),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    _form.markAllAsTouched();
    if (!_form.valid) {
      return;
    }
    final pin = (_form.control(_pinKey).value as String).trim();
    context.read<KeyTransferBloc>().add(KeyTransferEvent.submitPin(pin));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<KeyTransferBloc>(),
      child: PageRoot(
        title: 'Enter Transfer PIN',
        body: BlocConsumer<KeyTransferBloc, KeyTransferState>(
          listener: _onStateChanged,
          builder: (context, state) {
            final isLoading = state.maybeWhen(
              completing: () => true,
              validatingToken: () => true,
              orElse: () => false,
            );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: ReactiveForm(
                formGroup: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppSpacing.xl),
                    const Center(
                      child: AppIcon(
                        icon: Icons.pin,
                        size: 64,
                        color: AppColorType.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppText.title(
                      'Enter PIN',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppText.body(
                      'Enter the 6-digit PIN shown on your other device',
                      textAlign: TextAlign.center,
                      colorType: AppColorType.textLight,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    AppContainer(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: ReactiveAppTextField(
                        formControlName: _pinKey,
                        labelText: '••••••',
                        maxLines: 1,
                        validationMessages: {
                          ValidationMessage.required: (_) =>
                              'Please enter the PIN',
                          ValidationMessage.minLength: (_) =>
                              'PIN must be 6 digits',
                          ValidationMessage.maxLength: (_) =>
                              'PIN must be 6 digits',
                          ValidationMessage.pattern: (_) =>
                              'PIN can only contain numbers',
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    ReactiveFormConsumer(
                      builder: (context, form, _) {
                        return AppButton.largePrimary(
                          text: 'Verify',
                          onPressed: () => _submit(context),
                          disabled: !form.valid || isLoading,
                          fullWidth: true,
                          isLoading: isLoading,
                          loadingText: 'Verifying...',
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppButton.text(
                      text: 'Cancel',
                      onPressed: isLoading
                          ? () {}
                          : () {
                              context.read<KeyTransferBloc>().add(
                                const KeyTransferEvent.retry(),
                              );
                              context.pop();
                            },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _onStateChanged(BuildContext context, KeyTransferState state) {
    state.maybeWhen(
      success: () {
        context.read<AuthBloc>().add(
          const AuthBlocEvent.encryptionKeyRecovered(),
        );
        const PostRecoverySyncRoute(isRecovery: true).go(context);
      },
      enteringPin: (_) {
        _form.control(_pinKey).reset();
      },
      orElse: () {},
    );
  }
}
