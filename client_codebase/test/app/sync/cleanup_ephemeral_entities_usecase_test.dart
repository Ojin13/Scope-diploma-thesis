import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/app/sync/cleanup_ephemeral_entities_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../helpers/test_helpers.dart';

void main() {
  late CleanupEphemeralEntitiesUseCase useCase;
  late MockDailyShopItemRepository shopRepo;
  late MockAdventureQuestMonsterRepository monsterRepo;
  late MockAdventureQuestRepository questRepo;
  late MockArenaFightRepository fightRepo;

  final fakeNow = DateTime(2026, 4, 11, 12);
  final expectedCutoff = fakeNow.subtract(ephemeralEntityRetention);

  setUpAll(initTestEnvironment);

  setUp(() {
    MockableDate.setTestNow(fakeNow);
    shopRepo = MockDailyShopItemRepository();
    monsterRepo = MockAdventureQuestMonsterRepository();
    questRepo = MockAdventureQuestRepository();
    fightRepo = MockArenaFightRepository();
    useCase = CleanupEphemeralEntitiesUseCase(
      shopRepo,
      monsterRepo,
      questRepo,
      fightRepo,
    );
  });

  tearDown(MockableDate.resetTestNow);

  void stubAllZero() {
    when(() => shopRepo.hardDeleteOlderThan(any())).thenAnswer((_) async => 0);
    when(
      () => monsterRepo.hardDeleteOlderThan(any()),
    ).thenAnswer((_) async => 0);
    when(() => questRepo.hardDeleteOlderThan(any())).thenAnswer((_) async => 0);
    when(() => fightRepo.hardDeleteOlderThan(any())).thenAnswer((_) async => 0);
  }

  test('passes localNow - retention as cutoff to all four repos', () async {
    when(() => shopRepo.hardDeleteOlderThan(any())).thenAnswer((_) async => 3);
    when(
      () => monsterRepo.hardDeleteOlderThan(any()),
    ).thenAnswer((_) async => 5);
    when(() => questRepo.hardDeleteOlderThan(any())).thenAnswer((_) async => 1);
    when(() => fightRepo.hardDeleteOlderThan(any())).thenAnswer((_) async => 0);

    final result = await useCase(NoParams());

    expect(result, isA<Success<void>>());
    verify(() => shopRepo.hardDeleteOlderThan(expectedCutoff)).called(1);
    verify(() => monsterRepo.hardDeleteOlderThan(expectedCutoff)).called(1);
    verify(() => questRepo.hardDeleteOlderThan(expectedCutoff)).called(1);
    verify(() => fightRepo.hardDeleteOlderThan(expectedCutoff)).called(1);
  });

  test(
    'deletes adventure_quest_monsters BEFORE adventure_quests (FK ordering)',
    () async {
      stubAllZero();

      await useCase(NoParams());

      verifyInOrder([
        () => monsterRepo.hardDeleteOlderThan(expectedCutoff),
        () => questRepo.hardDeleteOlderThan(expectedCutoff),
      ]);
    },
  );

  test('cutoff is exactly 8 days before now', () async {
    stubAllZero();

    await useCase(NoParams());

    final captured =
        verify(
              () => shopRepo.hardDeleteOlderThan(captureAny()),
            ).captured.single
            as DateTime;
    expect(fakeNow.difference(captured), const Duration(days: 8));
  });

  test('returns Failure when a repo throws', () async {
    when(
      () => shopRepo.hardDeleteOlderThan(any()),
    ).thenThrow(Exception('boom'));
    when(
      () => monsterRepo.hardDeleteOlderThan(any()),
    ).thenAnswer((_) async => 0);
    when(() => questRepo.hardDeleteOlderThan(any())).thenAnswer((_) async => 0);
    when(() => fightRepo.hardDeleteOlderThan(any())).thenAnswer((_) async => 0);

    final result = await useCase(NoParams());

    expect(result, isA<Failure<void>>());
  });

  test('succeeds when all repos return zero counts', () async {
    stubAllZero();

    final result = await useCase(NoParams());

    expect(result, isA<Success<void>>());
  });
}
