import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/arena/domain/models/arena_fight_history_entry.dart';
import 'package:scope/features/arena/domain/models/arena_opponent_profile.dart';
import 'package:scope/features/arena/domain/usecases/get_arena_fight_history_usecase.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetArenaFightHistoryUseCase usecase;
  late MockArenaFightRepository mockArenaFightRepository;
  late MockArenaRepository mockArenaRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    MockableDate.setTestNow(DateTime(2026, 3, 9));
    mockArenaFightRepository = MockArenaFightRepository();
    mockArenaRepository = MockArenaRepository();
    usecase = GetArenaFightHistoryUseCase(
      mockArenaFightRepository,
      mockArenaRepository,
    );
  });

  tearDown(MockableDate.resetTestNow);

  group('GetArenaFightHistoryUseCase', () {
    test('returns empty list when no fights exist', () async {
      when(
        () => mockArenaFightRepository.getSnapshot(),
      ).thenAnswer((_) async => const Success([]));

      final result = await usecase();

      expect(result, isA<Success<List<ArenaFightHistoryEntry>>>());
      expect((result as Success).value, isEmpty);
      verifyNever(
        () => mockArenaRepository.getBatchOpponentProfiles(any()),
      );
    });

    test('combines fights with batch-fetched opponent profiles', () async {
      final fight1 = ArenaFight(
        id: 'fight-1',
        opponentId: 'user-a',
        isVictory: true,
        numberOfTurns: 5,
        createdAt: DateTime(2026, 3, 9, 14),
      );
      final fight2 = ArenaFight(
        id: 'fight-2',
        opponentId: 'user-b',
        isVictory: false,
        numberOfTurns: 3,
        createdAt: DateTime(2026, 3, 8, 10),
      );

      when(
        () => mockArenaFightRepository.getSnapshot(),
      ).thenAnswer((_) async => Success([fight1, fight2]));

      when(
        () => mockArenaRepository.getBatchOpponentProfiles(any()),
      ).thenAnswer(
        (_) async => const Success({
          'user-a': ArenaOpponentProfile(
            id: 'user-a',
            userName: 'Alice',
            expAmount: 100,
            avatarClass: AvatarClass.wizard,
          ),
          'user-b': ArenaOpponentProfile(
            id: 'user-b',
            userName: 'Bob',
            expAmount: 200,
            avatarClass: AvatarClass.knight,
          ),
        }),
      );

      final result = await usecase();

      expect(result, isA<Success<List<ArenaFightHistoryEntry>>>());
      final entries = (result as Success<List<ArenaFightHistoryEntry>>).value;
      expect(entries, hasLength(2));

      expect(entries[0].opponentName, 'Alice');
      expect(entries[0].isVictory, true);
      expect(entries[0].opponentAvatarClass, AvatarClass.wizard);
      expect(entries[1].opponentName, 'Bob');
      expect(entries[1].isVictory, false);

      verify(
        () => mockArenaRepository.getBatchOpponentProfiles(
          any(that: containsAll(['user-a', 'user-b'])),
        ),
      ).called(1);
    });

    test('deduplicates opponent IDs for batch request', () async {
      final fight1 = ArenaFight(
        id: 'fight-1',
        opponentId: 'user-a',
        isVictory: true,
        numberOfTurns: 5,
      );
      final fight2 = ArenaFight(
        id: 'fight-2',
        opponentId: 'user-a',
        isVictory: false,
        numberOfTurns: 3,
      );

      when(
        () => mockArenaFightRepository.getSnapshot(),
      ).thenAnswer((_) async => Success([fight1, fight2]));

      when(
        () => mockArenaRepository.getBatchOpponentProfiles(any()),
      ).thenAnswer(
        (_) async => const Success({
          'user-a': ArenaOpponentProfile(
            id: 'user-a',
            userName: 'Alice',
          ),
        }),
      );

      await usecase();

      verify(
        () => mockArenaRepository.getBatchOpponentProfiles(
          any(that: hasLength(1)),
        ),
      ).called(1);
    });

    test('uses fallback values when profile fetch fails', () async {
      final fight = ArenaFight(
        id: 'fight-1',
        opponentId: 'user-a',
        isVictory: true,
        numberOfTurns: 5,
      );

      when(
        () => mockArenaFightRepository.getSnapshot(),
      ).thenAnswer((_) async => Success([fight]));

      when(
        () => mockArenaRepository.getBatchOpponentProfiles(any()),
      ).thenAnswer((_) async => const Failure('Network error'));

      final result = await usecase();

      expect(result, isA<Success<List<ArenaFightHistoryEntry>>>());
      final entries = (result as Success<List<ArenaFightHistoryEntry>>).value;
      expect(entries, hasLength(1));
      expect(entries[0].opponentName, 'Unknown');
      expect(entries[0].opponentAvatarClass, isNull);
    });

    test('returns Failure when fight repository fails', () async {
      when(
        () => mockArenaFightRepository.getSnapshot(),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await usecase();

      expect(result, isA<Failure<List<ArenaFightHistoryEntry>>>());
    });
  });
}
