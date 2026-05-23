import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/checklist/domain/usecases/seed_checklist_items_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late SeedChecklistItemsUseCase usecase;
  late MockChecklistItemRepository mockChecklistItemRepository;
  late MockAuthRepository mockAuthRepository;
  late MockAnalyticsService mockAnalyticsService;

  const testUserId = 'test-user-id';

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(const AnalyticsEvent.checklistStarted());
  });

  setUp(() {
    mockChecklistItemRepository = MockChecklistItemRepository();
    mockAuthRepository = MockAuthRepository();
    mockAnalyticsService = MockAnalyticsService();
    usecase = SeedChecklistItemsUseCase(
      mockChecklistItemRepository,
      mockAuthRepository,
      mockAnalyticsService,
    );

    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});
  });

  void stubAuthUserId([String? userId = testUserId]) {
    when(
      () => mockAuthRepository.getCurrentUserId(),
    ).thenReturn(Success(userId));
  }

  group('SeedChecklistItemsUseCase', () {
    test('returns Success(null) when no user is logged in', () async {
      // Arrange
      when(
        () => mockAuthRepository.getCurrentUserId(),
      ).thenReturn(const Success(null));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, isA<Success<void>>());
      verifyNever(() => mockChecklistItemRepository.seed(any()));
    });

    test('returns Success(null) when getCurrentUserId fails', () async {
      // Arrange
      when(
        () => mockAuthRepository.getCurrentUserId(),
      ).thenReturn(const Failure('auth error'));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, isA<Success<void>>());
      verifyNever(() => mockChecklistItemRepository.seed(any()));
    });

    test('seeds all checklist items when none exist', () async {
      // Arrange
      stubAuthUserId();
      when(
        () => mockChecklistItemRepository.getSnapshot(),
      ).thenAnswer((_) async => const Success(<ChecklistItem>[]));

      when(
        () => mockChecklistItemRepository.seed(any()),
      ).thenAnswer((_) async => const Success(null));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, isA<Success<void>>());
      verify(
        () => mockChecklistItemRepository.seed(any()),
      ).called(ChecklistItemType.values.length);
    });

    test(
      'fires checklistStarted analytics event on very first seed',
      () async {
        // Arrange
        stubAuthUserId();
        when(
          () => mockChecklistItemRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<ChecklistItem>[]));
        when(
          () => mockChecklistItemRepository.seed(any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        await usecase(NoParams());

        // Assert
        final captured = verify(
          () => mockAnalyticsService.logEvent(captureAny()),
        ).captured;
        expect(captured, hasLength(1));
        expect(captured.single, isA<ChecklistStartedEvent>());
      },
    );

    test(
      'does NOT fire checklistStarted when items already exist (resumed seed)',
      () async {
        // Arrange
        stubAuthUserId();
        when(() => mockChecklistItemRepository.getSnapshot()).thenAnswer(
          (_) async => Success([
            ChecklistItem(
              id: '${testUserId}_checklist_createCustomHabit',
              itemType: ChecklistItemType.createCustomHabit,
              isCompleted: false,
              isDeleted: false,
            ),
          ]),
        );
        when(
          () => mockChecklistItemRepository.seed(any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        await usecase(NoParams());

        // Assert
        verifyNever(() => mockAnalyticsService.logEvent(any()));
      },
    );

    test(
      'seeds one item per ChecklistItemType with deterministic IDs',
      () async {
        // Arrange
        stubAuthUserId();
        when(
          () => mockChecklistItemRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success(<ChecklistItem>[]));

        final seededItems = <ChecklistItem>[];
        when(
          () => mockChecklistItemRepository.seed(any()),
        ).thenAnswer((invocation) async {
          final item = invocation.positionalArguments[0] as ChecklistItem;
          seededItems.add(item);
          return const Success(null);
        });

        // Act
        await usecase(NoParams());

        // Assert
        expect(seededItems, hasLength(ChecklistItemType.values.length));

        final seededTypes = seededItems.map((item) => item.itemType).toSet();
        for (final type in ChecklistItemType.values) {
          expect(seededTypes, contains(type));
        }

        for (final item in seededItems) {
          expect(
            item.id,
            '${testUserId}_checklist_${item.itemType.name}',
          );
          expect(item.isCompleted, isFalse);
          expect(item.isDeleted, isFalse);
        }
      },
    );

    test('does not re-seed items that already exist (matched by ID)', () async {
      // Arrange
      final existingItems = [
        ChecklistItem(
          id: '${testUserId}_checklist_createCustomHabit',
          itemType: ChecklistItemType.createCustomHabit,
          isCompleted: true,
          isDeleted: false,
        ),
        ChecklistItem(
          id: '${testUserId}_checklist_getPremadeHabit',
          itemType: ChecklistItemType.getPremadeHabit,
          isCompleted: false,
          isDeleted: false,
        ),
        ChecklistItem(
          id: '${testUserId}_checklist_createFirstCustomGoal',
          itemType: ChecklistItemType.createFirstCustomGoal,
          isCompleted: false,
          isDeleted: false,
        ),
      ];

      stubAuthUserId();
      when(
        () => mockChecklistItemRepository.getSnapshot(),
      ).thenAnswer((_) async => Success(existingItems));

      final seededItems = <ChecklistItem>[];
      when(
        () => mockChecklistItemRepository.seed(any()),
      ).thenAnswer((invocation) async {
        final item = invocation.positionalArguments[0] as ChecklistItem;
        seededItems.add(item);
        return const Success(null);
      });

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, isA<Success<void>>());
      verify(
        () => mockChecklistItemRepository.seed(any()),
      ).called(ChecklistItemType.values.length - existingItems.length);

      final seededTypes = seededItems.map((item) => item.itemType).toSet();
      expect(
        seededTypes,
        isNot(contains(ChecklistItemType.createCustomHabit)),
      );
      expect(seededTypes, isNot(contains(ChecklistItemType.getPremadeHabit)));
      expect(
        seededTypes,
        isNot(contains(ChecklistItemType.createFirstCustomGoal)),
      );
    });

    test('returns Failure when repository seed fails', () async {
      // Arrange
      stubAuthUserId();
      when(
        () => mockChecklistItemRepository.getSnapshot(),
      ).thenAnswer((_) async => const Success(<ChecklistItem>[]));

      when(
        () => mockChecklistItemRepository.seed(any()),
      ).thenAnswer((_) async => const Failure('db error'));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, isA<Failure<void>>());
    });

    test('returns Failure when exception is thrown', () async {
      // Arrange
      stubAuthUserId();
      when(
        () => mockChecklistItemRepository.getSnapshot(),
      ).thenThrow(Exception('unexpected'));

      // Act
      final result = await usecase(NoParams());

      // Assert
      expect(result, isA<Failure<void>>());
    });

    test(
      'proceeds with seeding even when getSnapshot returns Failure',
      () async {
        // Arrange
        stubAuthUserId();
        when(
          () => mockChecklistItemRepository.getSnapshot(),
        ).thenAnswer((_) async => const Failure('snapshot error'));

        when(
          () => mockChecklistItemRepository.seed(any()),
        ).thenAnswer((_) async => const Success(null));

        // Act
        final result = await usecase(NoParams());

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockChecklistItemRepository.seed(any()),
        ).called(ChecklistItemType.values.length);
      },
    );
  });
}
