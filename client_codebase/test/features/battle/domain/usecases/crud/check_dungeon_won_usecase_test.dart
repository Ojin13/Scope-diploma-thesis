import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/usecases/crud/check_dungeon_won_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../helpers/mocks.dart';

void main() {
  late CheckDungeonWonUseCase useCase;
  late MockDungeonFightRepository mockRepository;

  setUp(() {
    mockRepository = MockDungeonFightRepository();
    useCase = CheckDungeonWonUseCase(mockRepository);
  });

  DungeonFight createFight({
    String dungeonId = 'dungeon-1',
    bool isVictory = true,
    bool isDeleted = false,
  }) {
    return DungeonFight(
      id: 'fight-1',
      dungeonId: dungeonId,
      isVictory: isVictory,
      isDeleted: isDeleted,
    );
  }

  test('emits true when a victorious fight exists for the dungeonId', () async {
    when(() => mockRepository.getStream()).thenReturn(
      Success(Stream.value([createFight()])),
    );

    final result = useCase('dungeon-1');

    expect(result, isA<Success<Stream<bool>>>());
    final stream = (result as Success<Stream<bool>>).value;
    expect(await stream.first, true);
  });

  test('emits false when no fights exist', () async {
    when(() => mockRepository.getStream()).thenReturn(
      Success(Stream.value([])),
    );

    final result = useCase('dungeon-1');

    expect(result, isA<Success<Stream<bool>>>());
    final stream = (result as Success<Stream<bool>>).value;
    expect(await stream.first, false);
  });

  test('emits false when only defeat fights exist', () async {
    when(() => mockRepository.getStream()).thenReturn(
      Success(Stream.value([createFight(isVictory: false)])),
    );

    final result = useCase('dungeon-1');

    expect(result, isA<Success<Stream<bool>>>());
    final stream = (result as Success<Stream<bool>>).value;
    expect(await stream.first, false);
  });

  test('emits false for deleted victory fights', () async {
    when(() => mockRepository.getStream()).thenReturn(
      Success(Stream.value([createFight(isDeleted: true)])),
    );

    final result = useCase('dungeon-1');

    expect(result, isA<Success<Stream<bool>>>());
    final stream = (result as Success<Stream<bool>>).value;
    expect(await stream.first, false);
  });

  test('emits false when victory exists for a different dungeonId', () async {
    when(() => mockRepository.getStream()).thenReturn(
      Success(Stream.value([createFight(dungeonId: 'other-dungeon')])),
    );

    final result = useCase('dungeon-1');

    expect(result, isA<Success<Stream<bool>>>());
    final stream = (result as Success<Stream<bool>>).value;
    expect(await stream.first, false);
  });

  test('returns Failure when repository fails', () {
    when(() => mockRepository.getStream()).thenReturn(
      const Failure('Stream error'),
    );

    final result = useCase('dungeon-1');

    expect(result, isA<Failure<Stream<bool>>>());
  });
}
