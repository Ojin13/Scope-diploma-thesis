import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/arena/domain/usecases/buy_arena_entry_usecase.dart';
import 'package:scope_core/layers/data/remote/dto/arena/arena_charges_dto.dart';
import 'package:scope_core/layers/data/remote/dto/arena/purchase_arena_entry_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/arena/purchase_arena_entry_response_dto.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late BuyArenaEntryUseCase usecase;
  late MockUserRepository mockUserRepository;
  late MockRemoteDbDataSource mockRemote;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      const PurchaseArenaEntryRequestDto(idempotencyKey: '', cost: 0),
    );
  });

  setUp(() {
    mockUserRepository = MockUserRepository();
    mockRemote = MockRemoteDbDataSource();
    usecase = BuyArenaEntryUseCase(mockUserRepository, mockRemote);
  });

  final level1EntryCost = calculateArenaEntryCost(1);

  PurchaseArenaEntryResponseDto response({int gold = 100}) =>
      PurchaseArenaEntryResponseDto(
        goldAmount: gold,
        silverAmount: 0,
        charges: const ArenaChargesDto(
          free: 4,
          purchased: 1,
          used: 0,
          available: 5,
          hasJournalEntryToday: true,
        ),
      );

  group('BuyArenaEntryUseCase', () {
    test('calls backend with computed cost and updates local gold', () async {
      final user = AppUserBuilder().withGoldAmount(500).build();
      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(user));
      when(
        () => mockRemote.purchaseArenaEntry(any()),
      ).thenAnswer((_) async => Success(response(gold: 500 - level1EntryCost)));
      when(
        () => mockUserRepository.setGoldAmount(any()),
      ).thenAnswer((_) async => Success(user));

      final result = await usecase();

      expect(result, isA<Success<void>>());
      final captured =
          verify(
                () => mockRemote.purchaseArenaEntry(captureAny()),
              ).captured.single
              as PurchaseArenaEntryRequestDto;
      expect(captured.cost, level1EntryCost);
      expect(captured.idempotencyKey, isNotEmpty);
      verify(
        () => mockUserRepository.setGoldAmount(500 - level1EntryCost),
      ).called(1);
    });

    test('returns Failure when remote purchase fails', () async {
      final user = AppUserBuilder().withGoldAmount(500).build();
      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(user));
      when(() => mockRemote.purchaseArenaEntry(any())).thenAnswer(
        (_) async => const Failure(
          'Insufficient gold',
          errorCode: ApiErrorCode.insufficientGold,
        ),
      );

      final result = await usecase();

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockUserRepository.setGoldAmount(any()));
    });

    test('returns Failure when getCurrentUser returns null', () async {
      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Success(null));

      final result = await usecase();

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockRemote.purchaseArenaEntry(any()));
    });

    test('returns Failure when getCurrentUser fails', () async {
      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await usecase();

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockRemote.purchaseArenaEntry(any()));
    });
  });
}
