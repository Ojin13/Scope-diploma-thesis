import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late CompleteChecklistItemUseCase usecase;
  late MockChecklistItemRepository mockChecklistItemRepository;
  late MockUserRepository mockUserRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockUserEventQueuer mockUserEventQueuer;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockChecklistItemRepository = MockChecklistItemRepository();
    mockUserRepository = MockUserRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockUserEventQueuer = MockUserEventQueuer();

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async {});

    when(
      () => mockChecklistItemRepository.getSnapshot(),
    ).thenAnswer((_) async => const Success(<ChecklistItem>[]));
    when(
      () => mockUserRepository.getCurrentUser(),
    ).thenAnswer((_) async => const Success(null));

    usecase = CompleteChecklistItemUseCase(
      mockChecklistItemRepository,
      mockUserRepository,
      mockAnalyticsService,
      mockUserEventQueuer,
    );
  });

  group('CompleteChecklistItemUseCase', () {
    const itemType = ChecklistItemType.createCustomHabit;

    test(
      'marks item complete and grants gold and exp when newly completed',
      () async {
        // Arrange
        when(
          () => mockChecklistItemRepository.markComplete(itemType),
        ).thenAnswer((_) async => const Success(true));

        when(
          () => mockUserRepository.grantGold(any()),
        ).thenAnswer((_) async => Success(AppUserBuilder().build()));

        when(
          () => mockUserRepository.grantExp(any()),
        ).thenAnswer((_) async => Success(AppUserBuilder().build()));

        when(
          () => mockAnalyticsService.logEvent(any()),
        ).thenAnswer((_) async {});

        // Act
        final result = await usecase(itemType);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockChecklistItemRepository.markComplete(itemType),
        ).called(1);
        verify(() => mockUserRepository.grantGold(15)).called(1);
        verify(() => mockUserRepository.grantExp(10)).called(1);
      },
    );

    test(
      'returns early without granting rewards when already completed',
      () async {
        // Arrange
        when(
          () => mockChecklistItemRepository.markComplete(itemType),
        ).thenAnswer((_) async => const Success(false));

        // Act
        final result = await usecase(itemType);

        // Assert
        expect(result, isA<Success<void>>());
        verifyNever(() => mockUserRepository.grantGold(any()));
        verifyNever(() => mockUserRepository.grantExp(any()));
        verifyNever(() => mockAnalyticsService.logEvent(any()));
      },
    );

    test(
      'logs analytics event with funnel metadata on new completion',
      () async {
        // Arrange
        final user = AppUserBuilder()
            .withCreatedAt(
              MockableDate.localNow().subtract(const Duration(hours: 5)),
            )
            .build();

        when(
          () => mockChecklistItemRepository.markComplete(itemType),
        ).thenAnswer((_) async => const Success(true));

        when(
          () => mockUserRepository.grantGold(any()),
        ).thenAnswer((_) async => Success(user));

        when(
          () => mockUserRepository.grantExp(any()),
        ).thenAnswer((_) async => Success(user));

        when(
          () => mockUserRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(user));

        when(() => mockChecklistItemRepository.getSnapshot()).thenAnswer(
          (_) async => Success([
            ChecklistItem(
              id: 'u_checklist_${itemType.name}',
              itemType: itemType,
              isCompleted: true,
              isDeleted: false,
            ),
          ]),
        );

        when(
          () => mockAnalyticsService.logEvent(any()),
        ).thenAnswer((_) async {});

        // Act
        await usecase(itemType);

        // Assert
        final captured = verify(
          () => mockAnalyticsService.logEvent(captureAny()),
        ).captured;

        expect(captured, hasLength(1));
        final event = captured.first as AnalyticsEvent;
        expect(event, isA<ChecklistItemCompletedEvent>());
        final completedEvent = event as ChecklistItemCompletedEvent;
        expect(completedEvent.item, itemType);
        expect(completedEvent.stepNumber, 1);
        expect(completedEvent.totalCompleted, 1);
        expect(completedEvent.hoursSinceAccountCreated, 5);
      },
    );

    test('returns Failure when markComplete fails', () async {
      // Arrange
      when(
        () => mockChecklistItemRepository.markComplete(itemType),
      ).thenAnswer((_) async => const Failure('db error'));

      // Act
      final result = await usecase(itemType);

      // Assert
      expect(result, isA<Failure<void>>());
      verifyNever(() => mockUserRepository.grantGold(any()));
      verifyNever(() => mockUserRepository.grantExp(any()));
      verifyNever(() => mockAnalyticsService.logEvent(any()));
    });

    test('returns Failure when exception is thrown', () async {
      // Arrange
      when(
        () => mockChecklistItemRepository.markComplete(itemType),
      ).thenThrow(Exception('unexpected'));

      // Act
      final result = await usecase(itemType);

      // Assert
      expect(result, isA<Failure<void>>());
    });
  });
}
