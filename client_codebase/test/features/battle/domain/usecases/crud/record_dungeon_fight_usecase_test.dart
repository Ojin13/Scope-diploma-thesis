import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/usecases/crud/record_dungeon_fight_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../helpers/mocks.dart';

void main() {
  late RecordDungeonFightUseCase useCase;
  late MockDungeonFightRepository mockRepository;

  setUp(() {
    mockRepository = MockDungeonFightRepository();
    useCase = RecordDungeonFightUseCase(mockRepository);
  });

  setUpAll(() {
    registerFallbackValue(
      DungeonFight(
        id: 'fallback',
        dungeonId: 'fallback',
        isVictory: false,
      ),
    );
  });

  test('creates new record when no existing fight for dungeon', () async {
    when(() => mockRepository.getByDungeonId('dungeon-1')).thenAnswer(
      (_) async => const Success(null),
    );
    when(() => mockRepository.create(any())).thenAnswer(
      (invocation) async {
        final fight = invocation.positionalArguments[0] as DungeonFight;
        return Success(fight);
      },
    );

    final result = await useCase(
      dungeonId: 'dungeon-1',
      isVictory: true,
    );

    expect(result, isA<Success<DungeonFight>>());
    final fight = (result as Success<DungeonFight>).value;
    expect(fight.dungeonId, 'dungeon-1');
    expect(fight.isVictory, true);
    verify(() => mockRepository.create(any())).called(1);
  });

  test('updates existing record and increments attempts', () async {
    final existing = DungeonFight(
      id: 'existing-id',
      dungeonId: 'dungeon-1',
      isVictory: false,
      numberOfAttempts: 3,
    );
    when(() => mockRepository.getByDungeonId('dungeon-1')).thenAnswer(
      (_) async => Success(existing),
    );
    when(() => mockRepository.update(any())).thenAnswer(
      (invocation) async {
        final fight = invocation.positionalArguments[0] as DungeonFight;
        return Success(fight);
      },
    );

    final result = await useCase(
      dungeonId: 'dungeon-1',
      isVictory: true,
    );

    expect(result, isA<Success<DungeonFight>>());
    final fight = (result as Success<DungeonFight>).value;
    expect(fight.id, 'existing-id');
    expect(fight.isVictory, true);
    expect(fight.numberOfAttempts, 4);
    verify(() => mockRepository.update(any())).called(1);
    verifyNever(() => mockRepository.create(any()));
  });

  test('preserves victory status once won', () async {
    final existing = DungeonFight(
      id: 'existing-id',
      dungeonId: 'dungeon-1',
      isVictory: true,
      numberOfAttempts: 2,
    );
    when(() => mockRepository.getByDungeonId('dungeon-1')).thenAnswer(
      (_) async => Success(existing),
    );
    when(() => mockRepository.update(any())).thenAnswer(
      (invocation) async {
        final fight = invocation.positionalArguments[0] as DungeonFight;
        return Success(fight);
      },
    );

    final result = await useCase(
      dungeonId: 'dungeon-1',
      isVictory: false,
    );

    expect(result, isA<Success<DungeonFight>>());
    final fight = (result as Success<DungeonFight>).value;
    expect(fight.isVictory, true);
    expect(fight.numberOfAttempts, 3);
  });

  test('falls back to create when lookup fails', () async {
    when(() => mockRepository.getByDungeonId('dungeon-1')).thenAnswer(
      (_) async => const Failure('DB error'),
    );
    when(() => mockRepository.create(any())).thenAnswer(
      (invocation) async {
        final fight = invocation.positionalArguments[0] as DungeonFight;
        return Success(fight);
      },
    );

    final result = await useCase(
      dungeonId: 'dungeon-1',
      isVictory: false,
    );

    expect(result, isA<Success<DungeonFight>>());
    verify(() => mockRepository.create(any())).called(1);
  });
}
