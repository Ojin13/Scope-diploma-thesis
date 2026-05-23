import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/buttons/app_icon_button.dart';
import 'package:scope_design/widgets/text/app_text.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class AppNumberInput extends StatefulWidget {
  const AppNumberInput({
    super.key,
    this.controller,
    this.onChanged,
    this.showIncrementDecrementButtons = true,
    this.labelText = '',
    this.enabled = true,
    this.minValue,
    this.maxValue,
    this.step = 1,
    this.allowDecimals = false,
    this.errorText,
    this.initialValue,
  });

  final void Function(int)? onChanged;
  final bool showIncrementDecrementButtons;
  final String labelText;
  final bool enabled;
  final int? minValue;
  final int? maxValue;
  final int step;
  final bool allowDecimals;
  final TextEditingController? controller;
  final String? errorText;
  final int? initialValue;

  @override
  State<AppNumberInput> createState() => AppNumberInputState();
}

class AppNumberInputState extends State<AppNumberInput> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  TextEditingController? _internalController;

  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TextEditingController(
        text: widget.initialValue?.toString() ?? '',
      );
    }
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void didUpdateWidget(AppNumberInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only touch the controller when we own it.
    final newText = widget.initialValue?.toString() ?? '';
    if (widget.controller == null &&
        widget.initialValue != oldWidget.initialValue &&
        newText != _internalController?.text) {
      _internalController?.text = newText;
    }
  }

  @override
  void dispose() {
    _internalController?.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  int get _currentValue {
    final text = _effectiveController.text;

    if (text.isEmpty) return widget.minValue ?? 0;
    return int.tryParse(text) ?? widget.minValue ?? 0;
  }

  bool get _canIncrement {
    if (!widget.enabled) return false;
    if (widget.maxValue == null) return true;
    return _currentValue + widget.step <= widget.maxValue!;
  }

  bool get _canDecrement {
    if (!widget.enabled) return false;
    if (widget.minValue == null) return true;
    return _currentValue - widget.step >= widget.minValue!;
  }

  void _increment() {
    if (!_canIncrement) return;
    final newValue = _currentValue + widget.step;
    _effectiveController.text = newValue.toString();
    widget.onChanged?.call(newValue);
    setState(() {});
  }

  void _decrement() {
    if (!_canDecrement) return;
    final newValue = _currentValue - widget.step;
    _effectiveController.text = newValue.toString();
    widget.onChanged?.call(newValue);
    setState(() {});
  }

  void _handleTextChanged(String value) {
    if (value.isEmpty) {
      widget.onChanged?.call(widget.minValue ?? 0);
      setState(() {});
      return;
    }

    final parsedValue = int.tryParse(value);
    if (parsedValue != null) {
      var constrainedValue = parsedValue;
      if (widget.minValue != null && constrainedValue < widget.minValue!) {
        constrainedValue = widget.minValue!;
      }
      if (widget.maxValue != null && constrainedValue > widget.maxValue!) {
        constrainedValue = widget.maxValue!;
      }
      widget.onChanged?.call(constrainedValue);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>();
    final hasError = widget.errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          constraints: const BoxConstraints(
            minHeight: ElementConstraints.minInputFieldHeight,
          ),
          duration: const Duration(milliseconds: 100),
          decoration: BoxDecoration(
            color: appColors?.inputColor,
            borderRadius: BorderRadius.circular(AppRadius.smallRadius),
            border: Border.all(
              color: hasError
                  ? appColors!.error
                  : _isFocused
                  ? appColors!.primary
                  : appColors!.inputColor,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  style: AppTextStyles.body,
                  cursorColor: appColors.primary,
                  onTapOutside: (_) {
                    _focusNode.unfocus();
                  },
                  controller: _effectiveController,
                  enabled: widget.enabled,
                  focusNode: _focusNode,
                  keyboardType: widget.allowDecimals
                      ? const TextInputType.numberWithOptions(decimal: true)
                      : TextInputType.number,
                  inputFormatters: [
                    if (!widget.allowDecimals)
                      if (widget.minValue != null && widget.minValue! < 0)
                        FilteringTextInputFormatter.allow(RegExp(r'^-?\d*$'))
                      else
                        FilteringTextInputFormatter.digitsOnly,
                  ],
                  onChanged: _handleTextChanged,
                  decoration: InputDecoration(
                    label: AppText.body(
                      widget.labelText,
                      colorType: AppColorType.textDark,
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.never,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.sm,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        AppRadius.smallRadius,
                      ),
                      borderSide: BorderSide.none,
                    ),
                    filled: false,
                  ),
                ),
              ),
              if (widget.showIncrementDecrementButtons) ...[
                const SizedBox(width: AppSpacing.xs),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildIncrementDecrementButton(
                      Icons.remove_rounded,
                      _decrement,
                      disabled: !_canDecrement,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    _buildIncrementDecrementButton(
                      Icons.add_rounded,
                      _increment,
                      disabled: !_canIncrement,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                ),
                const SizedBox(width: AppSpacing.xs),
              ],
            ],
          ),
        ),
        if (hasError && widget.errorText != '') ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.errorMessage(widget.errorText),
        ],
      ],
    );
  }

  Widget _buildIncrementDecrementButton(
    IconData icon,
    VoidCallback onPressed, {
    bool disabled = false,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIconButton(
          backgroundColor: AppColorType.primaryTransparent,
          iconColor: AppColorType.primary,
          icon: icon,
          onPressed: onPressed,
          disabled: disabled,
          ignorePadding: true,
          size: 28,
        ),
      ],
    );
  }
}
