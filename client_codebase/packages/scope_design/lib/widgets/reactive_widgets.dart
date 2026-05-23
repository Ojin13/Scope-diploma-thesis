import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/widgets/buttons/app_switch.dart';
import 'package:scope_design/widgets/input/app_dropdown_select.dart';
import 'package:scope_design/widgets/input/app_number_input.dart';
import 'package:scope_design/widgets/input/app_text_field.dart';

// Wrappers so our input widgets play nicely with reactive_forms.
class ReactiveAppTextField extends ReactiveFormField<String, String> {
  ReactiveAppTextField({
    required super.formControlName,
    super.key,
    super.validationMessages,
    String labelText = '',
    bool obscureText = false,
    int maxLines = 3,
    int minLines = 1,
    bool unlimitedLines = false,
    bool isTitle = false,
    bool isTransparent = false,
    bool readOnly = false,
    AppColorType? customFillColorType,
    bool showFocusBorder = true,
    bool showConstantBorder = false,
    bool showErrorText = true,
    ValueChanged<String?>? onChange,
    VoidCallback? onSubmit,
    FocusNode? focusNode,
  }) : super(
         builder: (ReactiveFormFieldState<String, String> field) {
           return AppTextField(
             labelText: labelText,
             obscureText: obscureText,
             unlimitedLines: unlimitedLines,
             maxLines: obscureText ? 1 : maxLines,
             minLines: obscureText ? 1 : minLines,
             initialValue: field.value,
             focusNode: focusNode,
             enabled: !readOnly,
             onChanged: (value) {
               field.didChange(value);
               onChange?.call(value);
             },
             onSubmitted: onSubmit != null ? (_) => onSubmit() : null,
             errorText: field.errorText != null
                 ? (showErrorText ? field.errorText : '')
                 : null,
             isTitle: isTitle,
             isTransparent: isTransparent,
             customFillColorType: customFillColorType,
             showFocusBorder: showFocusBorder,
             showConstantBorder: showConstantBorder,
           );
         },
       );
}

class ReactiveAppNumberInput extends ReactiveFormField<int, int> {
  ReactiveAppNumberInput({
    required super.formControlName,
    super.key,
    super.validationMessages,
    String labelText = '',
    bool showIncrementDecrementButtons = true,
    int? minValue,
    int? maxValue,
    int step = 1,
    bool allowDecimals = false,
    bool showErrorText = true,
    ValueChanged<int?>? onChange,
  }) : super(
         builder: (ReactiveFormFieldState<int, int> field) {
           return AppNumberInput(
             labelText: labelText,
             showIncrementDecrementButtons: showIncrementDecrementButtons,
             minValue: minValue,
             maxValue: maxValue,
             step: step,
             allowDecimals: allowDecimals,
             initialValue: field.value,
             onChanged: (value) {
               field.didChange(value);
               onChange?.call(value);
             },
             errorText: field.errorText != null
                 ? (showErrorText ? field.errorText : '')
                 : null,
           );
         },
       );
}

class ReactiveAppDropdownSelect<T> extends ReactiveFormField<T, T> {
  ReactiveAppDropdownSelect({
    required super.formControlName,
    required List<SelectItem<T>> items,
    super.key,
    super.validationMessages,
    String? hintText = 'Select',
    bool includeNoneOption = false,
    bool showErrorText = true,
    bool enabled = true,
    ValueChanged<T?>? onChange,
  }) : super(
         builder: (ReactiveFormFieldState<T, T> field) {
           return AppDropdownSelect<T>(
             selectedValue: field.value,
             enabled: enabled,
             items: items,
             hintText: hintText,
             includeNoneOption: includeNoneOption,
             onValueChanged: (value) {
               field.didChange(value);
               onChange?.call(value);
             },
             errorText: field.errorText != null
                 ? (showErrorText ? field.errorText : '')
                 : null,
           );
         },
       );
}

class ReactiveAppSwitch extends ReactiveFormField<bool, bool> {
  ReactiveAppSwitch({
    required super.formControlName,
    super.key,
    super.validationMessages,
    ValueChanged<bool>? onChange,
  }) : super(
         builder: (ReactiveFormFieldState<bool, bool> field) {
           return AppSwitch(
             value: field.value ?? false,
             onChanged: (value) {
               field.didChange(value);
               onChange?.call(value);
             },
           );
         },
       );
}
