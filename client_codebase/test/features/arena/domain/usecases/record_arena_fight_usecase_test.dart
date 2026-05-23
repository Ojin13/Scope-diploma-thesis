import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/arena/domain/usecases/record_arena_fight_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late RecordArenaFightUseCase usecase;
  late MockArenaFightRepository mockArenaFightRepository;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      ArenaFight(
        id: 'fallback',
        opponentId: 'fallback',
        isVictory: false,
        numberOfTurns: 0,
      ),
    );
    registerFallbackValue(
      const AnalyticsEvent.battleCompleted(
        source: EventBattleSource.arena,
        result: EventBattleResult.victory,
        itemDropped: false,
      ),
    );
  });

  setUp(() {
    MockableDate.setTestNow(DateTime(2026, 3, 9));
    mockArenaFightRepository = MockArenaFightRepository();
    mockAnalyticsService = MockAnalyticsService();
    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});
    usecase = RecordArenaFightUseCase(
      mockArenaFightRepository,
      mockAnalyticsService,
    );
  });

  tearDown(MockableDate.resetTestNow);

  group('RecordArenaFightUseCase', () {
    test('creates an ArenaFight and adds it to the repository', () async {
      when(
        () => mockArenaFightRepository.create(any()),
      ).thenAnswer((invocation) async {
        final fight = invocation.positionalArguments.first as ArenaFight;
        return Success(fight);
      });

      final result = await usecase(
        opponentId: 'opponent-123',
        isVictory: true,
        numberOfTurns: 7,
      );

      expect(result, isA<Success<ArenaFight>>());
      final fight = (result as Success<ArenaFight>).value;
      expect(fight.opponentId, 'opponent-123');
      expect(fight.isVictory, true);
      expect(fight.numberOfTurns, 7);
      expect(fight.id, isNotEmpty);

      verify(() => mockArenaFightRepository.create(any())).called(1);
    });

    test('logs battleCompleted analytics event with arena source', () async {
      when(
        () => mockArenaFightRepository.create(any()),
      ).thenAnswer((invocation) async {
        final fight = invocation.positionalArguments.first as ArenaFight;
        return Success(fight);
      });

      await usecase(
        opponentId: 'opponent-123',
        isVictory: false,
        numberOfTurns: 4,
      );

      verify(
        () => mockAnalyticsService.logEvent(
          const AnalyticsEvent.battleCompleted(
            source: EventBattleSource.arena,
            result: EventBattleResult.defeat,
            itemDropped: false,
          ),
        ),
      ).called(1);
    });

    test('returns Failure when repository fails', () async {
      when(
        () => mockArenaFightRepository.create(any()),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await usecase(
        opponentId: 'opponent-123',
        isVictory: false,
        numberOfTurns: 3,
      );

      expect(result, isA<Failure<ArenaFight>>());
    });
  });
}
