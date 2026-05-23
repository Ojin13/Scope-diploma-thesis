import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/retry_adventure_quest_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late RetryAdventureQuestUseCase useCase;
  late MockUserRepository userRepository;
  late MockAdventureQuestRepository questRepository;
  late MockUserEventQueuer mockUserEventQueuer;

  final testDate = DateTime(2026, 2, 28);

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(AdventureQuestBuilder().build());
  });

  setUp(() {
    MockableDate.setTestNow(testDate);
    userRepository = MockUserRepository();
    questRepository = MockAdventureQuestRepository();
    mockUserEventQueuer = MockUserEventQueuer();

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
      ),
    ).thenAnswer((_) async {});

    useCase = RetryAdventureQuestUseCase(
      userRepository,
      questRepository,
      mockUserEventQueuer,
    );
  });

  tearDown(MockableDate.resetTestNow);

  group('RetryAdventureQuestUseCase', () {
    test(
      'deducts retry cost (21% of gold reward, min 10g) and resets defeated state',
      () async {
        final quest = AdventureQuestBuilder()
            .defeated()
            .withGoldReward(100)
            .withTimerEndTime(
              MockableDate.utcNow().subtract(const Duration(minutes: 5)),
            )
            .build();

        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer(
          (_) async => Success(AppUserBuilder().withGoldAmount(200).build()),
        );

        when(
          () => userRepository.grantGold(any()),
        ).thenAnswer(
          (_) async => Success(AppUserBuilder().withGoldAmount(179).build()),
        );

        when(
          () => questRepository.update(any()),
        ).thenAnswer((_) async => Success(quest.copyWith(isDefeated: false)));

        final result = await useCase.call(quest);

        expect(result, isA<Success<void>>());
        verify(() => userRepository.grantGold(-21)).called(1);
        verify(
          () => questRepository.update(
            any(
              that: isA<AdventureQuest>().having(
                (q) => q.isDefeated,
                'isDefeated',
                false,
              ),
            ),
          ),
        ).called(1);
      },
    );

    test('retry cost has a minimum floor of 10g', () async {
      final quest = AdventureQuestBuilder()
          .defeated()
          .withGoldReward(20)
          .withTimerEndTime(
            MockableDate.utcNow().subtract(const Duration(minutes: 5)),
          )
          .build();

      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer(
        (_) async => Success(AppUserBuilder().withGoldAmount(100).build()),
      );

      when(
        () => userRepository.grantGold(any()),
      ).thenAnswer(
        (_) async => Success(AppUserBuilder().withGoldAmount(90).build()),
      );

      when(
        () => questRepository.update(any()),
      ).thenAnswer((_) async => Success(quest.copyWith(isDefeated: false)));

      final result = await useCase.call(quest);

      expect(result, isA<Success<void>>());
      verify(() => userRepository.grantGold(-10)).called(1);
    });

    test('returns Failure when quest is not in defeated state', () async {
      final quest = AdventureQuestBuilder().build();

      final result = await useCase.call(quest);

      expect(result, isA<Failure<void>>());
      verifyNever(() => userRepository.getCurrentUser());
    });

    test('returns Failure when user has insufficient gold', () async {
      final quest = AdventureQuestBuilder()
          .defeated()
          .withGoldReward(100)
          .withTimerEndTime(
            MockableDate.utcNow().subtract(const Duration(minutes: 5)),
          )
          .build();

      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer(
        (_) async => Success(AppUserBuilder().withGoldAmount(20).build()),
      );

      final result = await useCase.call(quest);

      expect(result, isA<Failure<void>>());
      verifyNever(() => userRepository.grantGold(any()));
    });

    test('returns Failure when gold deduction fails', () async {
      final quest = AdventureQuestBuilder()
          .defeated()
          .withTimerEndTime(
            MockableDate.utcNow().subtract(const Duration(minutes: 5)),
          )
          .build();

      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer(
        (_) async => Success(AppUserBuilder().withGoldAmount(100).build()),
      );

      when(
        () => userRepository.grantGold(any()),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await useCase.call(quest);

      expect(result, isA<Failure<void>>());
    });

    test('returns Failure when user not found', () async {
      final quest = AdventureQuestBuilder()
          .defeated()
          .withTimerEndTime(
            MockableDate.utcNow().subtract(const Duration(minutes: 5)),
          )
          .build();

      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase.call(quest);

      expect(result, isA<Failure<void>>());
    });
  });
}
