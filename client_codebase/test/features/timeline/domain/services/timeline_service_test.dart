import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/timeline/domain/models/timeline_data.dart';
import 'package:scope/features/timeline/domain/services/timeline_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

void main() {
  late TimelineService service;

  final testNow = DateTime(2025, 7, 16, 10, 30);

  setUp(() {
    MockableDate.setTestNow(testNow);
    service = TimelineService();
  });

  tearDown(MockableDate.resetTestNow);

  group('TimelineService', () {
    group('initial state', () {
      test(
        'currentData defaults to day mode with today as selected and focus date',
        () {
          final data = service.currentData;

          expect(data.timelineMode, TimelineMode.day);
          expect(data.selectedDate, testNow);
          expect(data.focusDate, testNow);
        },
      );
    });

    group('updateTimelineState', () {
      test('updating selectedDate preserves mode and focusDate', () {
        final newDate = DateTime(2025, 8);

        service.updateTimelineState(selectedDate: newDate);

        final data = service.currentData;
        expect(data.selectedDate, newDate);
        expect(data.focusDate, testNow);
        expect(data.timelineMode, TimelineMode.day);
      });

      test('updating mode preserves selectedDate and focusDate', () {
        service.updateTimelineState(mode: TimelineMode.week);

        final data = service.currentData;
        expect(data.timelineMode, TimelineMode.week);
        expect(data.selectedDate, testNow);
        expect(data.focusDate, testNow);
      });

      test('updating focusDate preserves selectedDate and mode', () {
        final newFocus = DateTime(2025, 8, 5);

        service.updateTimelineState(focusDate: newFocus);

        final data = service.currentData;
        expect(data.focusDate, newFocus);
        expect(data.selectedDate, testNow);
        expect(data.timelineMode, TimelineMode.day);
      });

      test('updating all fields at once applies all changes', () {
        final newSelected = DateTime(2025, 9);
        final newFocus = DateTime(2025, 9, 5);

        service.updateTimelineState(
          selectedDate: newSelected,
          mode: TimelineMode.month,
          focusDate: newFocus,
        );

        final data = service.currentData;
        expect(data.selectedDate, newSelected);
        expect(data.timelineMode, TimelineMode.month);
        expect(data.focusDate, newFocus);
      });

      test('stream emits updated value', () async {
        final newDate = DateTime(2025, 8);

        unawaited(
          expectLater(
            service.timelineStream,
            emitsInOrder([
              // BehaviorSubject replays current value on listen
              predicate<TimelineData>((d) => d.selectedDate == testNow),
              predicate<TimelineData>((d) => d.selectedDate == newDate),
            ]),
          ),
        );

        service.updateTimelineState(selectedDate: newDate);
      });
    });
  });
}
