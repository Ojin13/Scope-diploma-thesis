import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/recovery_code_holder.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope_core/layers/domain/services/auth_facade.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/reactive_widgets.dart';

class RecoveryCodeEntryPage extends StatefulWidget {
  const RecoveryCodeEntryPage({super.key});

  @override
  State<RecoveryCodeEntryPage> createState() => _RecoveryCodeEntryPageState();
}

class _RecoveryCodeEntryPageState extends State<RecoveryCodeEntryPage> {
  static const String _recoveryCodeKey = 'recoveryCode';
  static const String _invalidLengthKey = 'invalidLength';
  static const String _invalidCharactersKey = 'invalidCharacters';

  static final _alphanumericRegex = RegExp(r'^[a-zA-Z0-9]+$');

  late final FormGroup _form;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      _recoveryCodeKey: FormControl<String>(
        validators: [Validators.required, _recoveryCodeFormatValidator],
      ),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  static Validator<dynamic> get _recoveryCodeFormatValidator =>
      Validators.delegate((control) {
        final value = control.value;
        if (value is! String || value.isEmpty) {
          return null;
        }
        final cleaned = value.replaceAll(RegExp(r'[-\s]'), '');
        if (cleaned.length != 16) {
          return {_invalidLengthKey: true};
        }
        if (!_alphanumericRegex.hasMatch(cleaned)) {
          return {_invalidCharactersKey: true};
        }
        return null;
      });

  String _formatRecoveryCode(String input) {
    final cleaned = input.replaceAll(RegExp(r'[-\s]'), '');
    final buffer = StringBuffer();

    for (var i = 0; i < cleaned.length; i++) {
      buffer.write(cleaned[i]);
      if ((i + 1) % 4 == 0 && i != cleaned.length - 1) {
        buffer.write('-');
      }
    }

    return buffer.toString();
  }

  Future<void> _onSubmit() async {
    _form.markAllAsTouched();
    if (!_form.valid) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final raw = (_form.control(_recoveryCodeKey).value as String).trim();
      final recoveryCode = _formatRecoveryCode(raw);
      final authFacade = GetIt.I<AuthFacade>();
      final snackBarService = GetIt.I<SnackBarService>();

      final result = await authFacade.restoreKeyFromRecoveryCodeUseCase(
        recoveryCode,
      );

      if (!mounted) {
        return;
      }

      switch (result) {
        case Success(:final value):
          if (mounted) {
            getIt<RecoveryCodeHolder>().set(
              value,
              isPostRecovery: true,
            );
            unawaited(
              const RecoveryCodeDisplayRoute().push<void>(context),
            );
          }
        case Failure(:final message):
          snackBarService.showSnackBar(
            message: message,
            type: SnackBarType.error,
          );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Enter Recovery Code',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: ReactiveForm(
          formGroup: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.lg),
              AppText.body(
                'Enter the recovery code you saved when you first set up your account.',
                textAlign: TextAlign.center,
                colorType: AppColorType.textLight,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppContainer(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: ReactiveAppTextField(
                  formControlName: _recoveryCodeKey,
                  labelText: 'xxxx-xxxx-xxxx-xxxx',
                  maxLines: 1,
                  validationMessages: {
                    ValidationMessage.required: (_) =>
                        'Please enter your recovery code',
                    _invalidLengthKey: (_) =>
                        'Recovery code must be 16 characters (xxxx-xxxx-xxxx-xxxx)',
                    _invalidCharactersKey: (_) =>
                        'Recovery code can only contain letters and numbers',
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton.largePrimary(
                text: 'Restore Key',
                isLoading: _isLoading,
                disabled: _isLoading,
                onPressed: _onSubmit,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton.text(text: 'Cancel', onPressed: () => context.pop()),
              const SizedBox(height: AppSpacing.xl),
              AppText.small(
                'Your recovery code is case-sensitive. Make sure to enter it exactly as you saved it.',
                textAlign: TextAlign.center,
                colorType: AppColorType.textLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
