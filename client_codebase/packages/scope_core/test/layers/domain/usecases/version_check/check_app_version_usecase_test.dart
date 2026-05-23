import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/models/version_check/version_check_result.dart';
import 'package:scope_core/layers/domain/models/version_check/version_config.dart';
import 'package:scope_core/layers/domain/usecases/version_check/check_app_version_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockRemoteConfigRepository mockRepository;
  late CheckAppVersionUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRepository = MockRemoteConfigRepository();
    useCase = CheckAppVersionUseCase(mockRepository);
  });

  group('CheckAppVersionUseCase', () {
    test(
      'returns forceUpdate when current version is below min version',
      () async {
        when(() => mockRepository.fetchVersionConfig()).thenAnswer(
          (_) async => const VersionConfig(
            minVersion: '2.0.0',
            recommendedVersion: '2.5.0',
            storeUrl: 'https://store.example.com',
          ),
        );

        final result = await useCase(
          const AppVersionCheckParams(version: '1.5.0', buildNumber: '1'),
        );

        expect(result, isA<Success<VersionCheckResult>>());
        final value = result.getValue()!;
        expect(value.requirement, UpdateRequirement.forceUpdate);
        expect(value.storeUrl, 'https://store.example.com');
      },
    );

    test(
      'returns softUpdate when current version is below recommended but above min',
      () async {
        when(() => mockRepository.fetchVersionConfig()).thenAnswer(
          (_) async => const VersionConfig(
            minVersion: '1.0.0',
            recommendedVersion: '2.0.0',
            storeUrl: 'https://store.example.com',
          ),
        );

        final result = await useCase(
          const AppVersionCheckParams(version: '1.5.0', buildNumber: '1'),
        );

        expect(result, isA<Success<VersionCheckResult>>());
        final value = result.getValue()!;
        expect(value.requirement, UpdateRequirement.softUpdate);
        expect(value.storeUrl, 'https://store.example.com');
      },
    );

    test('returns none when current version meets recommended', () async {
      when(() => mockRepository.fetchVersionConfig()).thenAnswer(
        (_) async => const VersionConfig(
          minVersion: '1.0.0',
          recommendedVersion: '2.0.0',
          storeUrl: 'https://store.example.com',
        ),
      );

      final result = await useCase(
        const AppVersionCheckParams(version: '2.0.0', buildNumber: '1'),
      );

      expect(result, isA<Success<VersionCheckResult>>());
      expect(result.getValue()!.requirement, UpdateRequirement.none);
    });

    test('returns none when current version is above recommended', () async {
      when(() => mockRepository.fetchVersionConfig()).thenAnswer(
        (_) async => const VersionConfig(
          minVersion: '1.0.0',
          recommendedVersion: '2.0.0',
          storeUrl: 'https://store.example.com',
        ),
      );

      final result = await useCase(
        const AppVersionCheckParams(version: '3.0.0', buildNumber: '1'),
      );

      expect(result, isA<Success<VersionCheckResult>>());
      expect(result.getValue()!.requirement, UpdateRequirement.none);
    });

    test('returns none (fail-open) when repository returns null', () async {
      when(
        () => mockRepository.fetchVersionConfig(),
      ).thenAnswer((_) async => null);

      final result = await useCase(
        const AppVersionCheckParams(version: '1.0.0', buildNumber: '1'),
      );

      expect(result, isA<Success<VersionCheckResult>>());
      expect(result.getValue()!.requirement, UpdateRequirement.none);
    });

    test(
      'prioritizes forceUpdate over softUpdate when below both thresholds',
      () async {
        when(() => mockRepository.fetchVersionConfig()).thenAnswer(
          (_) async => const VersionConfig(
            minVersion: '2.0.0',
            recommendedVersion: '3.0.0',
            storeUrl: 'https://store.example.com',
          ),
        );

        final result = await useCase(
          const AppVersionCheckParams(version: '1.0.0', buildNumber: '1'),
        );

        expect(result, isA<Success<VersionCheckResult>>());
        final value = result.getValue()!;
        expect(value.requirement, UpdateRequirement.forceUpdate);
      },
    );

    test(
      'returns forceUpdate when build number is below 4-segment minVersion',
      () async {
        when(() => mockRepository.fetchVersionConfig()).thenAnswer(
          (_) async => const VersionConfig(
            minVersion: '1.2.5.50',
            recommendedVersion: '1.2.5.50',
            storeUrl: 'https://store.example.com',
          ),
        );

        final result = await useCase(
          const AppVersionCheckParams(version: '1.2.5', buildNumber: '40'),
        );

        expect(result, isA<Success<VersionCheckResult>>());
        expect(result.getValue()!.requirement, UpdateRequirement.forceUpdate);
      },
    );

    test(
      'returns none when build number meets 4-segment minVersion',
      () async {
        when(() => mockRepository.fetchVersionConfig()).thenAnswer(
          (_) async => const VersionConfig(
            minVersion: '1.2.5.50',
            recommendedVersion: '1.2.5.50',
            storeUrl: 'https://store.example.com',
          ),
        );

        final result = await useCase(
          const AppVersionCheckParams(version: '1.2.5', buildNumber: '60'),
        );

        expect(result, isA<Success<VersionCheckResult>>());
        expect(result.getValue()!.requirement, UpdateRequirement.none);
      },
    );

    test(
      '3-segment minVersion ignores build number (backward compat)',
      () async {
        when(() => mockRepository.fetchVersionConfig()).thenAnswer(
          (_) async => const VersionConfig(
            minVersion: '1.2.5',
            recommendedVersion: '1.2.5',
            storeUrl: 'https://store.example.com',
          ),
        );

        final result = await useCase(
          const AppVersionCheckParams(version: '1.2.5', buildNumber: '1'),
        );

        expect(result, isA<Success<VersionCheckResult>>());
        expect(result.getValue()!.requirement, UpdateRequirement.none);
      },
    );

    test(
      'returns softUpdate when build number is below 4-segment recommendedVersion',
      () async {
        when(() => mockRepository.fetchVersionConfig()).thenAnswer(
          (_) async => const VersionConfig(
            minVersion: '1.0.0',
            recommendedVersion: '1.2.5.50',
            storeUrl: 'https://store.example.com',
          ),
        );

        final result = await useCase(
          const AppVersionCheckParams(version: '1.2.5', buildNumber: '40'),
        );

        expect(result, isA<Success<VersionCheckResult>>());
        expect(result.getValue()!.requirement, UpdateRequirement.softUpdate);
      },
    );

    test(
      'high build number cannot rescue a below-semver version',
      () async {
        when(() => mockRepository.fetchVersionConfig()).thenAnswer(
          (_) async => const VersionConfig(
            minVersion: '1.2.5',
            recommendedVersion: '1.2.5',
            storeUrl: 'https://store.example.com',
          ),
        );

        final result = await useCase(
          const AppVersionCheckParams(version: '1.2.0', buildNumber: '999'),
        );

        expect(result, isA<Success<VersionCheckResult>>());
        expect(result.getValue()!.requirement, UpdateRequirement.forceUpdate);
      },
    );
  });
}
