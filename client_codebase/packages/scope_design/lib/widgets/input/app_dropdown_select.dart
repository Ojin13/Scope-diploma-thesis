import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';

import 'package:scope_design/widgets/icons/app_icon.dart';

class SelectItem<T> {
  SelectItem({required this.value, required this.label});
  final T value;
  final String label;
}

class AppDropdownSelect<T> extends StatefulWidget {
  const AppDropdownSelect({
    required this.items,
    super.key,
    this.hintText = 'Select',
    this.onValueChanged,
    this.selectedValue,
    this.includeNoneOption = false,
    this.errorText,
    this.enabled = true,
    this.customBorderColor,
    this.customBackgroundColor,
  });

  final String? hintText;
  final List<SelectItem<T>> items;
  final ValueChanged<T?>? onValueChanged;
  final T? selectedValue;
  final bool includeNoneOption;
  final String? errorText;
  final bool enabled;
  final AppColorType? customBorderColor;
  final AppColorType? customBackgroundColor;

  @override
  State<AppDropdownSelect<T>> createState() => AppDropdownSelectState<T>();
}

class AppDropdownSelectState<T> extends State<AppDropdownSelect<T>> {
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;
    final appColors = Theme.of(context).extension<AppColors>();

    final dropdownItems = [
      if (widget.includeNoneOption)
        DropdownMenuItem<T>(
          child: AppText.body(
            widget.hintText ?? 'Select',
            colorType: AppColorType.textDark,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: false,
          ),
        ),
      ...widget.items.map(
        (SelectItem<T> item) => DropdownMenuItem<T>(
          value: item.value,
          child: AppText.body(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: false,
            colorType: widget.enabled
                ? AppColorType.textPrimary
                : AppColorType.textDark,
          ),
        ),
      ),
    ];

    // Fall back to null if the selected value is not in the item list.
    final validatedValue =
        dropdownItems.any((item) => item.value == widget.selectedValue)
        ? widget.selectedValue
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        IgnorePointer(
          ignoring: !widget.enabled,
          child: DropdownButtonHideUnderline(
            child: DropdownButton2<T>(
              isDense: true,
              buttonStyleData: ButtonStyleData(
                height: ElementConstraints.minInputFieldHeight,
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: hasError
                        ? appColors!.error
                        : (widget.customBorderColor != null
                              ? appColors!.getColor(widget.customBorderColor!)
                              : appColors!.inputColor),
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.smallRadius),
                  color: appColors.getColor(
                    widget.customBackgroundColor ?? AppColorType.inputColor,
                  ),
                ),
              ),
              isExpanded: true,
              hint: AppText.body(
                widget.hintText,
                colorType: AppColorType.textDark,
              ),
              items: dropdownItems,
              value: validatedValue,
              onChanged: widget.enabled ? widget.onValueChanged : null,
              onMenuStateChange: (isOpen) {
                setState(() {
                  this.isOpen = isOpen;
                });
              },
              iconStyleData: IconStyleData(
                icon: AnimatedRotation(
                  turns: isOpen ? 0.25 : 0,
                  duration: const Duration(milliseconds: 150),
                  child: AppIcon(
                    icon: Icons.chevron_right_rounded,
                    color: widget.enabled
                        ? AppColorType.primary
                        : AppColorType.textDark,
                  ),
                ),
              ),
              dropdownStyleData: DropdownStyleData(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.smallRadius),
                  color: appColors.getColor(AppColorType.inputColor),
                ),
              ),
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
}
