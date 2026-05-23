import 'package:reactive_forms/reactive_forms.dart';

abstract final class PasswordValidationMessage {
  static const String mustContainUppercase = 'mustContainUppercase';
  static const String mustContainDigit = 'mustContainDigit';
}

abstract final class PasswordValidators {
  static final _uppercaseRegex = RegExp('[A-Z]');
  static final _digitRegex = RegExp('[0-9]');

  static List<Validator<dynamic>> get newPasswordValidators => [
    Validators.required,
    Validators.minLength(6),
    mustContainUppercase,
    mustContainDigit,
  ];

  static Validator<dynamic> get mustContainUppercase =>
      Validators.delegate((control) {
        final value = control.value;
        if (value is! String || value.isEmpty) {
          return null;
        }
        if (!_uppercaseRegex.hasMatch(value)) {
          return {PasswordValidationMessage.mustContainUppercase: true};
        }
        return null;
      });

  static Validator<dynamic> get mustContainDigit =>
      Validators.delegate((control) {
        final value = control.value;
        if (value is! String || value.isEmpty) {
          return null;
        }
        if (!_digitRegex.hasMatch(value)) {
          return {PasswordValidationMessage.mustContainDigit: true};
        }
        return null;
      });

  static Map<String, String Function(Object)> get validationMessages => {
    ValidationMessage.required: (_) => 'Password is required',
    ValidationMessage.minLength: (_) =>
        'Password must be at least 6 characters',
    PasswordValidationMessage.mustContainUppercase: (_) =>
        'Password must contain at least one capital letter',
    PasswordValidationMessage.mustContainDigit: (_) =>
        'Password must contain at least one number',
  };
}
