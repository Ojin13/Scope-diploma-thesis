import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/checklist/domain/usecases/mark_checklist_complete_usecase.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MarkChecklistCompleteUseCase usecase;
  late MockUserRepository mockUserRepository;
  late MockUserEventRepository mockUserEventRepository;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      UserEvent(
        id: 'fallback',
        eventType: UserEventType.checklistCompleted,
        eventData: '{}',
        isDeleted: false,
      ),
    );
    registerFallbackValue(
      const AnalyticsEvent.checklistCompleted(
        durationHours: 0,
      ),
    );
  });

  setUp(() {
    mockUserRepository = MockUserRepository();
    mockUserEventRepository = MockUserEventRepository();
    mockAnalyticsService = MockAnalyticsService();
    usecase = MarkChecklistCompleteUseCase(
      mockUserRepository,
      mockUserEventRepository,
      mockAnalyticsService,
    );

    when(
      () => mockUserEventRepository.create(any()),
    ).thenAnswer(
      (_) async => Success(
        UserEvent(
          id: 'event-id',
          eventType: UserEventType.checklistCompleted,
          eventData: '{}',
          isDeleted: false,
        ),
      ),
    );

    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});
    when(
      () => mockAnalyticsService.setUserProperty(
        name: any(named: 'name'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {});
  });

  group('MarkChecklistCompleteUseCase', () {
    test(
      'returns Success, fires checklistCompleted event and sets user property',
      () async {
        // Arrange
        final createdAt = MockableDate.localNow().subtract(
          const Duration(hours: 48),
        );
        when(
          () => mockUserRepository.setChecklistCompleted(),
        ).thenAnswer(
          (_) async => Success(
            AppUser.empty('test-id').copyWith(
              hasCompletedChecklist: true,
              createdAt: createdAt,
            ),
          ),
        );

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockUserRepository.setChecklistCompleted()).called(1);

        final capturedUserEvent =
            verify(
                  () => mockUserEventRepository.create(captureAny()),
                ).captured.single
                as UserEvent;
        expect(capturedUserEvent.eventType, UserEventType.checklistCompleted);
        expect(capturedUserEvent.eventData, '{}');

        final capturedAnalytics =
            verify(
                  () => mockAnalyticsService.logEvent(captureAny()),
                ).captured.single
                as ChecklistCompletedEvent;
        expect(capturedAnalytics.durationHours, 48);

        verify(
          () => mockAnalyticsService.setUserProperty(
            name: AnalyticsConstants.userPropChecklistCompleted,
            value: 'true',
          ),
        ).called(1);
      },
    );

    test(
      'returns Failure and does not fire event when repository fails',
      () async {
        // Arrange
        when(
          () => mockUserRepository.setChecklistCompleted(),
        ).thenAnswer((_) async => const Failure('repo error'));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockUserEventRepository.create(any()));
      },
    );

    test('returns Failure when exception is thrown', () async {
      // Arrange
      when(
        () => mockUserRepository.setChecklistCompleted(),
      ).thenThrow(Exception('unexpected'));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, isA<Failure<void>>());
    });
  });
}
