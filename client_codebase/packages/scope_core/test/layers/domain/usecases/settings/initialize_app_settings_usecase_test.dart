import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/settings/initialize_app_settings_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockSettingsRepository mockSettingsRepository;
  late MockTranslationService mockTranslationService;
  late MockSettingsService mockSettingsService;
  late InitializeAppSettingsUseCase useCase;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(ThemeMode.system);
  });

  setUp(() {
    mockSettingsRepository = MockSettingsRepository();
    mockTranslationService = MockTranslationService();
    mockSettingsService = MockSettingsService();
    useCase = InitializeAppSettingsUseCase(
      mockSettingsRepository,
      mockTranslationService,
      mockSettingsService,
    );
  });

  group('InitializeAppSettingsUseCase', () {
    test(
      'should return Success with existing settings when both settings exist',
      () async {
        // Arrange
        const existingThemeMode = ThemeMode.dark;
        final existingSyncTime = DateTime(2025, 6, 15);
        const existingConsent = true;

        when(
          () => mockSettingsRepository.getThemeSettings(),
        ).thenAnswer((_) async => const Success(existingThemeMode));
        when(
          () => mockSettingsRepository.getLastSyncTime(),
        ).thenAnswer((_) async => Success(existingSyncTime));
        when(
          () => mockSettingsRepository.getAnalyticsConsent(),
        ).thenAnswer((_) async => const Success(existingConsent));
        when(
          () => mockSettingsRepository.getOnboardingCompleted(),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockSettingsRepository.getHabitReminderEnabled(),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockSettingsRepository.getHabitReminderMinuteOfDay(),
        ).thenAnswer((_) async => const Success(1200));
        when(
          () => mockSettingsRepository.getQuestNotificationsEnabled(),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockSettingsRepository.getRetrospectionRemindersEnabled(),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockSettingsRepository.getTaskIndicatorSetting(
            key: any(named: 'key'),
          ),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockSettingsService.updateSettingsStream(
            themeMode: existingThemeMode,
            lastSyncTime: existingSyncTime,
            analyticsConsent: existingConsent,
            hasCompletedOnboarding: true,
            habitReminderEnabled: true,
            habitReminderMinuteOfDay: 1200,
            questNotificationsEnabled: true,
            retrospectionRemindersEnabled: true,
            showPriorityIndicator: any(named: 'showPriorityIndicator'),
            showDifficultyIndicator: any(named: 'showDifficultyIndicator'),
            showDeadlineIndicator: any(named: 'showDeadlineIndicator'),
            showTimePeriodIndicator: any(named: 'showTimePeriodIndicator'),
          ),
        ).thenReturn(null);

        // Act
        final result = await useCase(NoParams());

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockSettingsService.updateSettingsStream(
            themeMode: existingThemeMode,
            lastSyncTime: existingSyncTime,
            analyticsConsent: existingConsent,
            hasCompletedOnboarding: true,
            habitReminderEnabled: true,
            habitReminderMinuteOfDay: 1200,
            questNotificationsEnabled: true,
            retrospectionRemindersEnabled: true,
            showPriorityIndicator: any(named: 'showPriorityIndicator'),
            showDifficultyIndicator: any(named: 'showDifficultyIndicator'),
            showDeadlineIndicator: any(named: 'showDeadlineIndicator'),
            showTimePeriodIndicator: any(named: 'showTimePeriodIndicator'),
          ),
        ).called(1);
        verifyNever(
          () => mockSettingsRepository.setThemeSettings(
            themeMode: any(named: 'themeMode'),
          ),
        );
        verifyNever(
          () =>
              mockSettingsRepository.setLastSyncTime(time: any(named: 'time')),
        );
      },
    );

    test('should use default values when settings do not exist', () async {
      // Arrange
      when(
        () => mockSettingsRepository.getThemeSettings(),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.getLastSyncTime(),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.getAnalyticsConsent(),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.getOnboardingCompleted(),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.getHabitReminderEnabled(),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.getHabitReminderMinuteOfDay(),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.getQuestNotificationsEnabled(),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.getRetrospectionRemindersEnabled(),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.getTaskIndicatorSetting(
          key: any(named: 'key'),
        ),
      ).thenAnswer((_) async => const Failure('Not found'));
      when(
        () => mockSettingsRepository.setThemeSettings(
          themeMode: ThemeMode.dark,
        ),
      ).thenAnswer((_) async => const Success(true));
      when(
        () => mockSettingsRepository.setLastSyncTime(time: any(named: 'time')),
      ).thenAnswer((_) async => const Success(true));
      when(
        () => mockSettingsService.updateSettingsStream(
          themeMode: ThemeMode.dark,
          lastSyncTime: any(named: 'lastSyncTime'),
          hasCompletedOnboarding: false,
          habitReminderEnabled: true,
          habitReminderMinuteOfDay: 1200,
          questNotificationsEnabled: true,
          retrospectionRemindersEnabled: true,
          showPriorityIndicator: any(named: 'showPriorityIndicator'),
          showDifficultyIndicator: any(named: 'showDifficultyIndicator'),
          showDeadlineIndicator: any(named: 'showDeadlineIndicator'),
          showTimePeriodIndicator: any(named: 'showTimePeriodIndicator'),
        ),
      ).thenReturn(null);

      // Act
      final result = await useCase(NoParams());

      // Assert
      expect(result, isA<Success<void>>());
      verify(
        () => mockSettingsRepository.setThemeSettings(
          themeMode: ThemeMode.dark,
        ),
      ).called(1);
      verify(
        () => mockSettingsRepository.setLastSyncTime(time: any(named: 'time')),
      ).called(1);
      verify(
        () => mockSettingsService.updateSettingsStream(
          themeMode: ThemeMode.dark,
          lastSyncTime: any(named: 'lastSyncTime'),
          hasCompletedOnboarding: false,
          habitReminderEnabled: true,
          habitReminderMinuteOfDay: 1200,
          questNotificationsEnabled: true,
          retrospectionRemindersEnabled: true,
          showPriorityIndicator: any(named: 'showPriorityIndicator'),
          showDifficultyIndicator: any(named: 'showDifficultyIndicator'),
          showDeadlineIndicator: any(named: 'showDeadlineIndicator'),
          showTimePeriodIndicator: any(named: 'showTimePeriodIndicator'),
        ),
      ).called(1);
    });

    test('should return Failure when an exception is thrown', () async {
      // Arrange
      when(
        () => mockSettingsRepository.getThemeSettings(),
      ).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase(NoParams());

      // Assert
      expect(result, isA<Failure<void>>());
      verifyNever(
        () => mockSettingsService.updateSettingsStream(
          themeMode: any(named: 'themeMode'),
          lastSyncTime: any(named: 'lastSyncTime'),
          analyticsConsent: any(named: 'analyticsConsent'),
        ),
      );
    });
  });
}
