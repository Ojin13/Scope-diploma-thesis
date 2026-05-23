import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.labelText = '',
    this.obscureText = false,
    this.enabled = true,
    this.maxLines = 3,
    this.minLines = 1,
    this.errorText,
    this.initialValue,
    this.isTitle = false,
    this.isTransparent = false,
    this.customFillColorType,
    this.showFocusBorder = true,
    this.showConstantBorder = false,
    this.constantBorderColor,
    this.showClearButton = false,
    this.showSearchIcon = false,
    this.unlimitedLines = false,
    this.keyboardType,
    this.inputFormatters,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool obscureText;
  final bool enabled;
  final String labelText;
  final void Function(String)? onChanged;
  final ValueChanged<String>? onSubmitted;
  final int maxLines;
  final int minLines;
  final String? errorText;
  final String? initialValue;
  final bool isTitle;
  final bool isTransparent;
  final AppColorType? customFillColorType;
  final bool showFocusBorder;
  final bool showConstantBorder;
  final AppColorType? constantBorderColor;
  final bool showClearButton;
  final bool showSearchIcon;
  final bool unlimitedLines;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  @override
  State<AppTextField> createState() => AppTextFieldState();
}

class AppTextFieldState extends State<AppTextField>
    with SingleTickerProviderStateMixin {
  FocusNode? _internalFocusNode;
  bool _isFocused = false;
  bool _hasText = false;
  bool _obscured = false;
  TextEditingController? _internalController;
  late AnimationController _clearButtonAnimationController;
  late Animation<double> _clearButtonOpacity;

  FocusNode get _effectiveFocusNode => widget.focusNode ?? _internalFocusNode!;

  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    _obscured = widget.obscureText;
    if (widget.focusNode == null) {
      _internalFocusNode = FocusNode();
    }
    if (widget.controller == null) {
      _internalController = TextEditingController(text: widget.initialValue);
    }
    _hasText = _effectiveController.text.isNotEmpty;

    _clearButtonAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _clearButtonOpacity = CurvedAnimation(
      parent: _clearButtonAnimationController,
      curve: Curves.easeInOut,
    );

    if (_hasText) {
      _clearButtonAnimationController.value = 1.0;
    }

    _effectiveFocusNode.addListener(() {
      setState(() {
        _isFocused = _effectiveFocusNode.hasFocus;
      });
    });
    _effectiveController.addListener(() {
      final hasText = _effectiveController.text.isNotEmpty;
      if (hasText != _hasText) {
        setState(() {
          _hasText = hasText;
        });
        if (_hasText) {
          _clearButtonAnimationController.forward();
        } else {
          _clearButtonAnimationController.reverse();
        }
      }
    });
  }

  @override
  void didUpdateWidget(AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only touch the controller when we own it.
    if (widget.controller == null &&
        widget.initialValue != oldWidget.initialValue &&
        widget.initialValue != _internalController?.text) {
      _internalController?.text = widget.initialValue ?? '';
    }
  }

  @override
  void dispose() {
    _clearButtonAnimationController.dispose();
    _internalController?.dispose();
    _internalFocusNode?.dispose();
    super.dispose();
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
            color: widget.isTransparent
                ? Colors.transparent
                : appColors!.getColor(
                    widget.customFillColorType ?? AppColorType.inputColor,
                  ),
            borderRadius: BorderRadius.circular(AppRadius.smallRadius),
            border: Border.all(
              color: hasError
                  ? appColors!.error
                  : _isFocused
                  ? widget.showFocusBorder || widget.showConstantBorder
                        ? appColors!.primary
                        : appColors!.transparent
                  : widget.showConstantBorder
                  ? (appColors!.getColor(
                      widget.constantBorderColor ?? AppColorType.primary,
                    ))
                  : appColors!.inputColor,
            ),
          ),
          child: TextField(
            cursorColor: appColors.primary,
            onTapOutside: (_) {
              _effectiveFocusNode.unfocus();
            },
            minLines: widget.minLines,
            maxLines: widget.unlimitedLines ? null : widget.maxLines,
            controller: _effectiveController,
            obscureText: _obscured,
            enabled: widget.enabled,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
            focusNode: _effectiveFocusNode,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            style: widget.isTitle ? AppTextStyles.title : AppTextStyles.body,
            decoration: InputDecoration(
              label: widget.isTitle
                  ? AppText.title(
                      widget.labelText,
                      colorType: AppColorType.textDark,
                    )
                  : AppText.body(
                      widget.labelText,
                      colorType: AppColorType.textDark,
                    ),
              floatingLabelBehavior: FloatingLabelBehavior.never,
              alignLabelWithHint: true,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.sm,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.smallRadius),
                borderSide: BorderSide.none,
              ),
              filled: false,
              suffixIcon: widget.obscureText
                  ? _buildVisibilityToggle()
                  : widget.showClearButton
                  ? _buildClearIcon()
                  : widget.showSearchIcon
                  ? const AppIcon(
                      icon: Icons.search_rounded,
                      color: AppColorType.textDark,
                    )
                  : null,
              suffixIconConstraints:
                  widget.showClearButton || widget.obscureText
                  ? const BoxConstraints()
                  : null,
            ),
          ),
        ),
        if (hasError && widget.errorText != '') ...[
          const SizedBox(height: AppSpacing.xs),
          AppText.errorMessage(widget.errorText),
        ],
      ],
    );
  }

  Widget _buildVisibilityToggle() {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: AppIconButton(
        ignorePadding: true,
        icon: _obscured
            ? Icons.visibility_outlined
            : Icons.visibility_off_outlined,
        size: 24,
        onPressed: () {
          setState(() {
            _obscured = !_obscured;
          });
        },
        iconColor: AppColorType.textDark,
      ),
    );
  }

  Widget _buildClearIcon() {
    return FadeTransition(
      opacity: _clearButtonOpacity,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: AppIconButton(
          ignorePadding: true,
          icon: Icons.close,
          size: 24,
          onPressed: () {
            _effectiveController.clear();
            widget.onChanged?.call('');
          },
          iconColor: AppColorType.textDark,
        ),
      ),
    );
  }
}
