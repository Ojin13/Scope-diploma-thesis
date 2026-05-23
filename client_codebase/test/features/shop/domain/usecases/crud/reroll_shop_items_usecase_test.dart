import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/shop/domain/usecases/crud/reroll_shop_items_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../../test/helpers/test_helpers.dart';

void main() {
  late RerollShopItemsUseCase useCase;
  late MockUserRepository userRepository;
  late MockDailyShopService dailyShopService;
  late MockUserEventQueuer mockUserEventQueuer;

  setUpAll(initTestEnvironment);

  setUp(() {
    userRepository = MockUserRepository();
    dailyShopService = MockDailyShopService();
    mockUserEventQueuer = MockUserEventQueuer();

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
      ),
    ).thenAnswer((_) async {});

    useCase = RerollShopItemsUseCase(
      userRepository,
      dailyShopService,
      mockUserEventQueuer,
    );
  });

  final level1RerollCost = calculateRerollCost(1);

  group('RerollShopItemsUseCase', () {
    test('returns Failure when user has insufficient gold', () async {
      final user = AppUserBuilder()
          .withGoldAmount(level1RerollCost - 1)
          .build();
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(user));

      final result = await useCase.call(NoParams());

      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'Insufficient gold');
      verifyNever(() => userRepository.grantGold(any()));
      verifyNever(() => dailyShopService.regenerateShopItems());
    });

    test('returns Failure when no current user exists', () async {
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase.call(NoParams());

      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'No current user found');
    });

    test('returns Failure when getCurrentUser fails', () async {
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await useCase.call(NoParams());

      expect(result, isA<Failure<void>>());
    });

    test('deducts gold and regenerates shop on success', () async {
      final user = AppUserBuilder().withGoldAmount(500).build();
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(user));
      when(
        () => userRepository.grantGold(any()),
      ).thenAnswer((_) async => Success(user));
      when(
        () => dailyShopService.regenerateShopItems(),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase.call(NoParams());

      expect(result, isA<Success<void>>());
      verify(() => userRepository.grantGold(-level1RerollCost)).called(1);
      verify(() => dailyShopService.regenerateShopItems()).called(1);
    });

    test('refunds gold when regeneration fails', () async {
      final user = AppUserBuilder().withGoldAmount(500).build();
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(user));
      when(
        () => userRepository.grantGold(any()),
      ).thenAnswer((_) async => Success(user));
      when(
        () => dailyShopService.regenerateShopItems(),
      ).thenAnswer((_) async => const Failure('Generation failed'));

      final result = await useCase.call(NoParams());

      expect(result, isA<Failure<void>>());
      verifyInOrder([
        () => userRepository.grantGold(-level1RerollCost),
        () => userRepository.grantGold(level1RerollCost),
      ]);
    });

    test('returns Failure when gold deduction fails', () async {
      final user = AppUserBuilder().withGoldAmount(500).build();
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(user));
      when(
        () => userRepository.grantGold(any()),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await useCase.call(NoParams());

      expect(result, isA<Failure<void>>());
      verifyNever(() => dailyShopService.regenerateShopItems());
    });

    test('succeeds with exact gold amount', () async {
      final user = AppUserBuilder().withGoldAmount(level1RerollCost).build();
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(user));
      when(
        () => userRepository.grantGold(any()),
      ).thenAnswer((_) async => Success(user));
      when(
        () => dailyShopService.regenerateShopItems(),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase.call(NoParams());

      expect(result, isA<Success<void>>());
    });
  });
}
