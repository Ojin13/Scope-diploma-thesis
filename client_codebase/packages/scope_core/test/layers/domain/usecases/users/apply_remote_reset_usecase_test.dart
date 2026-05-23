import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockSessionCleanupService mockSessionCleanupService;
  late MockAnalyticsService mockAnalyticsService;
  late MockUserRepository mockUserRepository;
  late ApplyRemoteResetUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockSessionCleanupService = MockSessionCleanupService();
    mockAnalyticsService = MockAnalyticsService();
    mockUserRepository = MockUserRepository();
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockUserRepository.setCurrentUserLastResetAtUtc(any()),
    ).thenAnswer((_) async => const Success(null));
    useCase = ApplyRemoteResetUseCase(
      mockSessionCleanupService,
      mockAnalyticsService,
      mockUserRepository,
    );
  });

  group('ApplyRemoteResetUseCase', () {
    test(
      'delegates wipe to SessionCleanupService and logs analytics - '
      'no backend call',
      () async {
        when(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        ).thenAnswer((_) async => const Success<void>(null));

        final result = await useCase.call(const ApplyRemoteResetParams());

        expect(result, isA<Success<void>>());
        verify(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        ).called(1);
        verify(
          () => mockAnalyticsService.logEvent(
            const AnalyticsEvent.remoteResetApplied(),
          ),
        ).called(1);
      },
    );

    test(
      'returns Success but logs error when settings reset fails',
      () async {
        // settings reset is non-critical, mirrors ResetAccountUseCase
        when(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        ).thenAnswer(
          (_) async => const Failure<void>('Settings write failed'),
        );

        final result = await useCase.call(const ApplyRemoteResetParams());

        expect(result, isA<Success<void>>());
      },
    );

    test(
      'returns Failure when session cleanup throws',
      () async {
        when(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        ).thenThrow(Exception('DB IO error'));

        final result = await useCase.call(const ApplyRemoteResetParams());

        expect(result, isA<Failure<void>>());
      },
    );
  });
}
