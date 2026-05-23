import 'package:flutter/cupertino.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope_design/scope_design.dart';

class TimePickerService {
  // initialMinuteOfDay defaults to 1200 (20:00).
  static Future<int?> pickTime(
    BuildContext context, {
    int initialMinuteOfDay = 1200,
  }) async {
    return BottomSheetService.showBottomSheet<int>(
      customContext: context,
      sheetExtend: 0.4,
      usePadding: false,
      showHandle: false,
      child: _TimePickerContent(initialMinuteOfDay: initialMinuteOfDay),
    );
  }
}

class _TimePickerContent extends StatefulWidget {
  const _TimePickerContent({required this.initialMinuteOfDay});

  final int initialMinuteOfDay;

  @override
  State<_TimePickerContent> createState() => _TimePickerContentState();
}

class _TimePickerContentState extends State<_TimePickerContent> {
  late int _selectedHour;
  late int _selectedMinute;

  @override
  void initState() {
    super.initState();
    _selectedHour = widget.initialMinuteOfDay ~/ 60;
    _selectedMinute = widget.initialMinuteOfDay % 60;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.md,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppButton.text(
                text: 'Cancel',
                onPressed: () => Navigator.of(context).pop(),
              ),
              AppText.body('Select Time', boldText: true),
              AppButton.text(
                text: 'Done',
                onPressed: () {
                  final minuteOfDay = _selectedHour * 60 + _selectedMinute;
                  Navigator.of(context).pop(minuteOfDay);
                },
              ),
            ],
          ),
        ),

        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: SizedBox(
                height: 200,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.time,
                  initialDateTime: DateTime(
                    DateTime.now().year,
                    1,
                    1,
                    _selectedHour,
                    _selectedMinute,
                  ),
                  onDateTimeChanged: (dateTime) {
                    _selectedHour = dateTime.hour;
                    _selectedMinute = dateTime.minute;
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
