import 'package:flutter/cupertino.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope_design/scope_design.dart';

// Reusable duration picker that returns the selected duration,
// or null if the user cancels.
class DurationPickerService {
  static Future<Duration?> pickDuration(
    BuildContext context, {
    Duration initial = const Duration(minutes: 25),
  }) async {
    return BottomSheetService.showBottomSheet<Duration>(
      customContext: context,
      sheetExtend: 0.4,
      usePadding: false,
      showHandle: false,
      child: _DurationPickerContent(initial: initial),
    );
  }
}

class _DurationPickerContent extends StatefulWidget {
  const _DurationPickerContent({required this.initial});

  final Duration initial;

  @override
  State<_DurationPickerContent> createState() => _DurationPickerContentState();
}

class _DurationPickerContentState extends State<_DurationPickerContent> {
  late int _hours;
  late int _minutes;
  late int _seconds;

  static const int _maxHours = 23;

  @override
  void initState() {
    super.initState();
    _hours = widget.initial.inHours;
    _minutes = widget.initial.inMinutes.remainder(60);
    _seconds = widget.initial.inSeconds.remainder(60);
  }

  Duration get _selected => Duration(
    hours: _hours,
    minutes: _minutes,
    seconds: _seconds,
  );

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
              AppText.body('Pick a duration', boldText: true),
              AppButton.text(
                text: 'Done',
                onPressed: () {
                  if (_selected.inSeconds <= 0) {
                    Navigator.of(context).pop();
                    return;
                  }
                  Navigator.of(context).pop(_selected);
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildColumn(
                      count: _maxHours + 1,
                      initial: _hours,
                      label: 'h',
                      onSelected: (i) => _hours = i,
                    ),
                    _buildColumn(
                      count: 60,
                      initial: _minutes,
                      label: 'm',
                      onSelected: (i) => _minutes = i,
                    ),
                    _buildColumn(
                      count: 60,
                      initial: _seconds,
                      label: 's',
                      onSelected: (i) => _seconds = i,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColumn({
    required int count,
    required int initial,
    required String label,
    required ValueChanged<int> onSelected,
  }) {
    return SizedBox(
      width: 80,
      child: CupertinoPicker(
        itemExtent: 32,
        scrollController: FixedExtentScrollController(initialItem: initial),
        onSelectedItemChanged: onSelected,
        children: List<Widget>.generate(count, (i) {
          return Center(
            child: AppText.body('$i $label'),
          );
        }),
      ),
    );
  }
}
