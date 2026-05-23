import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/notification/cancel_habit_reminder_usecase.dart';
import 'package:scope/features/habits/domain/usecases/notification/habit_reminder_constants.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CancelHabitReminderUseCase usecase;
  late MockNotificationRepository mockNotificationRepository;
  late MockHabitCompletionChecker mockHabitCompletionChecker;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockNotificationRepository = MockNotificationRepository();
    mockHabitCompletionChecker = MockHabitCompletionChecker();

    when(
      () => mockNotificationRepository.cancelNotification(any()),
    ).thenAnswer((_) async {});

    usecase = CancelHabitReminderUseCase(
      mockNotificationRepository,
      mockHabitCompletionChecker,
    );
  });

  group('CancelHabitReminderUseCase', () {
    group('when all daily habits are completed', () {
      test('cancels the reminder notification', () async {
        // Arrange
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(
            emptyMeansCompleted: false,
          ),
        ).thenAnswer((_) async => true);

        // Act
        await usecase();

        // Assert
        verify(
          () => mockNotificationRepository.cancelNotification(
            habitReminderNotificationId,
          ),
        ).called(1);
      });
    });

    group('when some daily habits are incomplete', () {
      test('does not cancel the notification', () async {
        // Arrange
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(
            emptyMeansCompleted: false,
          ),
        ).thenAnswer((_) async => false);

        // Act
        await usecase();

        // Assert
        verifyNever(
          () => mockNotificationRepository.cancelNotification(any()),
        );
      });
    });

    group('when there are no daily habits', () {
      test('does not cancel (emptyMeansCompleted is false)', () async {
        // Arrange
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(
            emptyMeansCompleted: false,
          ),
        ).thenAnswer((_) async => false);

        // Act
        await usecase();

        // Assert
        verifyNever(
          () => mockNotificationRepository.cancelNotification(any()),
        );
      });
    });

    group('when completion check throws', () {
      test('does not throw and does not cancel', () async {
        // Arrange
        when(
          () => mockHabitCompletionChecker.areAllDailyHabitsCompleted(
            emptyMeansCompleted: false,
          ),
        ).thenThrow(Exception('db error'));

        // Act
        await usecase();

        // Assert
        verifyNever(
          () => mockNotificationRepository.cancelNotification(any()),
        );
      });
    });
  });
}
