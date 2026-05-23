import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/onboarding/domain/models/onboarding_profile.dart';
import 'package:scope/features/onboarding/domain/usecases/get_onboarding_from_prefs_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetOnboardingFromPrefsUseCase usecase;
  late MockSettingsRepository mockSettingsRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockSettingsRepository = MockSettingsRepository();
    usecase = GetOnboardingFromPrefsUseCase(mockSettingsRepository);
  });

  group('GetOnboardingFromPrefsUseCase', () {
    test(
      'returns null when no profile is saved (repo returns Failure)',
      () async {
        // Arrange
        when(
          () => mockSettingsRepository.getOnboardingProfile(),
        ).thenAnswer((_) async => const Failure('not found'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Success<OnboardingProfile?>>());
        expect((result as Success<OnboardingProfile?>).value, isNull);
      },
    );

    test(
      'deserializes and returns profile when repo returns saved JSON',
      () async {
        // Arrange
        const profile = OnboardingProfile(
          focusAreas: [RealLifeStatType.vitality],
          experienceLevel: OnboardingExperienceLevel.beginner,
        );
        final profileJson = jsonEncode(profile.toJson());

        when(
          () => mockSettingsRepository.getOnboardingProfile(),
        ).thenAnswer((_) async => Success(profileJson));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Success<OnboardingProfile?>>());
        final loaded = (result as Success<OnboardingProfile?>).value;
        expect(loaded, isNotNull);
        expect(loaded?.focusAreas, [RealLifeStatType.vitality]);
        expect(loaded?.experienceLevel, OnboardingExperienceLevel.beginner);
      },
    );

    test(
      'returns Failure when exception is thrown during deserialization',
      () async {
        // Arrange
        when(
          () => mockSettingsRepository.getOnboardingProfile(),
        ).thenAnswer((_) async => const Success('not valid json'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Failure<OnboardingProfile?>>());
      },
    );
  });
}
