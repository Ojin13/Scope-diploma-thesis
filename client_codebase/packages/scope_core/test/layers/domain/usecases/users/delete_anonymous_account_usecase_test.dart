import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/users/delete_anonymous_account_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockSessionCleanupService mockSessionCleanupService;
  late DeleteAnonymousAccountUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockSessionCleanupService = MockSessionCleanupService();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockSessionCleanupService.clearUserState(
        clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
      ),
    ).thenAnswer((_) async {});

    useCase = DeleteAnonymousAccountUseCase(
      mockAuthRepository,
      mockAnalyticsService,
      mockSessionCleanupService,
    );
  });

  group('DeleteAnonymousAccountUseCase', () {
    test(
      'returns Success when all operations succeed',
      () async {
        when(
          () => mockAuthRepository.deleteAccount(),
        ).thenAnswer((_) async => const Success<void>(null));

        final result = await useCase.call(NoParams());

        expect(result, isA<Success<void>>());
        verify(() => mockAnalyticsService.logEvent(any())).called(1);
        verify(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: true,
          ),
        ).called(1);
        verify(() => mockAuthRepository.deleteAccount()).called(1);
      },
    );

    test(
      'returns Failure when cleanup throws exception',
      () async {
        when(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
          ),
        ).thenThrow(Exception('Cleanup error'));

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Failed to delete anonymous account',
        );
        verifyNever(() => mockAuthRepository.deleteAccount());
      },
    );

    test(
      'continues to success even if Firebase deleteAccount fails '
      '(local data already cleared)',
      () async {
        when(
          () => mockAuthRepository.deleteAccount(),
        ).thenAnswer(
          (_) async => const Failure<void>('Firebase delete error'),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Success<void>>());
        verify(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: true,
          ),
        ).called(1);
        verify(() => mockAuthRepository.deleteAccount()).called(1);
      },
    );
  });
}
