import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/arena/domain/usecases/get_arena_charges_usecase.dart';
import 'package:scope_core/layers/data/remote/dto/arena/arena_charges_dto.dart';
import 'package:scope_core/layers/data/remote/dto/arena/get_arena_charges_response_dto.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GetArenaChargesUseCase usecase;
  late MockRemoteDbDataSource mockRemote;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRemote = MockRemoteDbDataSource();
    usecase = GetArenaChargesUseCase(mockRemote);
  });

  GetArenaChargesResponseDto buildResponse({
    required int free,
    required int purchased,
    required int used,
    required int available,
    required bool hasJournal,
  }) => GetArenaChargesResponseDto(
    charges: ArenaChargesDto(
      free: free,
      purchased: purchased,
      used: used,
      available: available,
      hasJournalEntryToday: hasJournal,
    ),
  );

  group('GetArenaChargesUseCase', () {
    test('maps backend response to domain result', () async {
      when(() => mockRemote.getArenaCharges()).thenAnswer(
        (_) async => Success(
          buildResponse(
            free: 4,
            purchased: 2,
            used: 1,
            available: 5,
            hasJournal: true,
          ),
        ),
      );

      final result = await usecase();

      expect(result, isA<Success<ArenaChargesResult>>());
      final charges = (result as Success<ArenaChargesResult>).value;
      expect(charges.availableCharges, 5);
      expect(charges.totalCharges, 6);
      expect(charges.purchasedCharges, 2);
      expect(charges.hasJournalEntryToday, true);
      expect(charges.freeChargesExhausted, false);
    });

    test('flags freeChargesExhausted when used >= free', () async {
      when(() => mockRemote.getArenaCharges()).thenAnswer(
        (_) async => Success(
          buildResponse(
            free: 4,
            purchased: 0,
            used: 4,
            available: 0,
            hasJournal: true,
          ),
        ),
      );

      final result = await usecase();

      final charges = (result as Success<ArenaChargesResult>).value;
      expect(charges.freeChargesExhausted, true);
      expect(charges.availableCharges, 0);
    });

    test(
      'does not flag freeChargesExhausted when no journal entry today',
      () async {
        when(() => mockRemote.getArenaCharges()).thenAnswer(
          (_) async => Success(
            buildResponse(
              free: 0,
              purchased: 0,
              used: 5,
              available: 0,
              hasJournal: false,
            ),
          ),
        );

        final result = await usecase();

        final charges = (result as Success<ArenaChargesResult>).value;
        expect(charges.freeChargesExhausted, false);
      },
    );

    test('propagates backend failure', () async {
      when(
        () => mockRemote.getArenaCharges(),
      ).thenAnswer((_) async => const Failure('network error'));

      final result = await usecase();

      expect(result, isA<Failure<ArenaChargesResult>>());
    });
  });
}
