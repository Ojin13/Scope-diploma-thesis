import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/settings/change_theme_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockSettingsRepository mockSettingsRepository;
  late MockTranslationService mockTranslationService;
  late MockSettingsService mockSettingsService;
  late MockAnalyticsService mockAnalyticsService;
  late ChangeThemeUseCase useCase;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(ThemeMode.system);
  });

  setUp(() {
    mockSettingsRepository = MockSettingsRepository();
    mockTranslationService = MockTranslationService();
    mockSettingsService = MockSettingsService();
    mockAnalyticsService = MockAnalyticsService();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});

    useCase = ChangeThemeUseCase(
      mockSettingsRepository,
      mockTranslationService,
      mockSettingsService,
    );
  });

  group('ChangeThemeUseCase', () {
    test(
      'should return Success and update settings stream when setThemeSettings succeeds',
      () async {
        // Arrange
        const themeMode = ThemeMode.dark;
        when(
          () => mockSettingsRepository.setThemeSettings(themeMode: themeMode),
        ).thenAnswer((_) async => const Success(true));
        when(
          () => mockSettingsService.updateSettingsStream(themeMode: themeMode),
        ).thenReturn(null);

        // Act
        final result = await useCase(themeMode);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockSettingsRepository.setThemeSettings(themeMode: themeMode),
        ).called(1);
        verify(
          () => mockSettingsService.updateSettingsStream(themeMode: themeMode),
        ).called(1);
      },
    );

    test(
      'should return Failure and NOT update settings stream when setThemeSettings fails',
      () async {
        // Arrange
        const themeMode = ThemeMode.light;
        when(
          () => mockSettingsRepository.setThemeSettings(themeMode: themeMode),
        ).thenAnswer((_) async => const Failure('Storage error'));

        // Act
        final result = await useCase(themeMode);

        // Assert
        expect(result, isA<Failure<void>>());
        verify(
          () => mockSettingsRepository.setThemeSettings(themeMode: themeMode),
        ).called(1);
        verifyNever(
          () => mockSettingsService.updateSettingsStream(
            themeMode: any(named: 'themeMode'),
          ),
        );
      },
    );

    test('should return Failure when an exception is thrown', () async {
      // Arrange
      const themeMode = ThemeMode.system;
      when(
        () => mockSettingsRepository.setThemeSettings(themeMode: themeMode),
      ).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase(themeMode);

      // Assert
      expect(result, isA<Failure<void>>());
      verifyNever(
        () => mockSettingsService.updateSettingsStream(
          themeMode: any(named: 'themeMode'),
        ),
      );
    });
  });
}
