import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/goals/domain/usecases/crud/complete_infocard_usecase.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CompleteInfocardUsecase usecase;
  late MockInfocardRepository mockInfocardRepository;
  late MockUserRepository mockUserRepository;
  late MockUserEventQueuer mockUserEventQueuer;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockInfocardRepository = MockInfocardRepository();
    mockUserRepository = MockUserRepository();
    mockUserEventQueuer = MockUserEventQueuer();

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async {});

    usecase = CompleteInfocardUsecase(
      mockInfocardRepository,
      mockUserRepository,
      mockUserEventQueuer,
    );
  });

  Infocard createInfocard({
    bool isRead = false,
    String goalId = 'goal-1',
  }) {
    return Infocard.empty('infocard-1').copyWith(
      name: 'Test Infocard',
      content: 'Some content',
      isRead: isRead,
      goalId: goalId,
    );
  }

  group('CompleteInfocardUsecase', () {
    const infocardId = 'infocard-1';
    const expAmount = ExpCalculationService.infocardCompletionExp;

    test(
      'returns Success with goalId and grants XP (no gold) when infocard is '
      'marked as read',
      () async {
        // Arrange
        final infocard = createInfocard();
        when(
          () => mockInfocardRepository.getById(infocardId),
        ).thenAnswer((_) async => Success(infocard));

        when(
          () => mockInfocardRepository.update(any()),
        ).thenAnswer((invocation) async {
          final updated = invocation.positionalArguments.first as Infocard;
          return Success(updated);
        });

        when(
          () => mockUserRepository.grantExp(expAmount),
        ).thenAnswer((_) async => Success(AppUserBuilder().build()));

        // Act
        final result = await usecase(infocardId);

        // Assert
        expect(result, isA<Success<String?>>());
        expect(result.getValue(), equals('goal-1'));
        final captured = verify(
          () => mockInfocardRepository.update(captureAny()),
        ).captured;
        expect(captured, hasLength(1));
        final updated = captured.single as Infocard;
        expect(updated.id, infocardId);
        expect(updated.isRead, isTrue);
        verifyNever(() => mockUserRepository.grantGold(any()));
        verify(() => mockUserRepository.grantExp(expAmount)).called(1);
        verify(
          () => mockUserEventQueuer.queueGrantRewardEvent(
            goldAmount: 0,
            expAmount: expAmount,
            reason: RewardReason.infocardCompletion,
            idempotencyKey: any(named: 'idempotencyKey'),
          ),
        ).called(1);
      },
    );

    test(
      'returns early Success(null) without granting rewards when already read',
      () async {
        // Arrange
        when(
          () => mockInfocardRepository.getById(infocardId),
        ).thenAnswer((_) async => Success(createInfocard(isRead: true)));

        // Act
        final result = await usecase(infocardId);

        // Assert
        expect(result, isA<Success<String?>>());
        expect(result.getValue(), isNull);
        verifyNever(() => mockInfocardRepository.update(any()));
        verifyNever(() => mockUserRepository.grantGold(any()));
        verifyNever(() => mockUserRepository.grantExp(any()));
      },
    );

    test('returns Failure when getById fails', () async {
      // Arrange
      when(
        () => mockInfocardRepository.getById(infocardId),
      ).thenAnswer((_) async => const Failure('Not found'));

      // Act
      final result = await usecase(infocardId);

      // Assert
      expect(result, isA<Failure<String?>>());
      verifyNever(() => mockInfocardRepository.update(any()));
    });

    test('returns Failure when update fails', () async {
      // Arrange
      when(
        () => mockInfocardRepository.getById(infocardId),
      ).thenAnswer((_) async => Success(createInfocard()));

      when(
        () => mockInfocardRepository.update(any()),
      ).thenAnswer((_) async => const Failure('Write error'));

      // Act
      final result = await usecase(infocardId);

      // Assert
      expect(result, isA<Failure<String?>>());
      verifyNever(() => mockUserRepository.grantExp(any()));
    });

    test('still succeeds when XP grant fails', () async {
      // Arrange
      final infocard = createInfocard();
      when(
        () => mockInfocardRepository.getById(infocardId),
      ).thenAnswer((_) async => Success(infocard));

      when(
        () => mockInfocardRepository.update(any()),
      ).thenAnswer((invocation) async {
        final updated = invocation.positionalArguments.first as Infocard;
        return Success(updated);
      });

      when(
        () => mockUserRepository.grantExp(expAmount),
      ).thenAnswer((_) async => const Failure('XP grant failed'));

      // Act
      final result = await usecase(infocardId);

      // Assert
      expect(result, isA<Success<String?>>());
    });
  });
}
