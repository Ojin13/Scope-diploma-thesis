import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/wishlist/domain/models/wishlist_item.dart';
import 'package:scope/features/wishlist/domain/repository/wishlist_item_repository.dart';
import 'package:scope/features/wishlist/domain/usecases/wishlist/buy_wishlist_item_usecase.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/data/local/tables/inventory/wishlist_item_status.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../../test/helpers/builders/app_user_builder.dart';

class MockWishlistItemRepository extends Mock
    implements WishlistItemRepository {}

class MockUserRepository extends Mock implements UserRepository {}

class MockUserEventQueuer extends Mock implements UserEventQueuer {}

void main() {
  late BuyWishlistItemUseCase useCase;
  late MockWishlistItemRepository wishlistItemRepository;
  late MockUserRepository userRepository;
  late MockUserEventQueuer userEventQueuer;

  final testItem = WishlistItem(
    id: 'wishlist-1',
    name: 'New Headphones',
    silverPrice: 5000,
    status: WishlistItemStatus.active,
    isDeleted: false,
    description: 'Sony WH-1000XM5',
  );

  setUpAll(() {
    registerFallbackValue(testItem);
    registerFallbackValue(RewardReason.wishlistPurchase);
  });

  setUp(() {
    wishlistItemRepository = MockWishlistItemRepository();
    userRepository = MockUserRepository();
    userEventQueuer = MockUserEventQueuer();

    when(
      () => userEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        silverAmount: any(named: 'silverAmount'),
        reason: any(named: 'reason'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async {});

    useCase = BuyWishlistItemUseCase(
      wishlistItemRepository,
      userRepository,
      userEventQueuer,
    );
  });

  group('BuyWishlistItemUseCase', () {
    test('returns Failure when item does not exist', () async {
      when(
        () => wishlistItemRepository.getById('wishlist-1'),
      ).thenAnswer((_) async => const Failure('not found'));

      final result = await useCase('wishlist-1');

      expect(result, isA<Failure<WishlistItem>>());
      verifyNever(() => userRepository.getCurrentUser());
    });

    test('returns Failure when item is already deleted', () async {
      final deletedItem = testItem.copyWith(isDeleted: true);

      when(
        () => wishlistItemRepository.getById('wishlist-1'),
      ).thenAnswer((_) async => Success(deletedItem));

      final result = await useCase('wishlist-1');

      expect(result, isA<Failure<WishlistItem>>());
      verifyNever(() => userRepository.getCurrentUser());
    });

    test('returns Failure when item is already purchased', () async {
      final purchasedItem = testItem.copyWith(
        status: WishlistItemStatus.purchased,
      );

      when(
        () => wishlistItemRepository.getById('wishlist-1'),
      ).thenAnswer((_) async => Success(purchasedItem));

      final result = await useCase('wishlist-1');

      expect(result, isA<Failure<WishlistItem>>());
      verifyNever(() => userRepository.getCurrentUser());
    });

    test('returns Failure when user has insufficient silver', () async {
      final poorUser = AppUserBuilder().withSilverAmount(4999).build();

      when(
        () => wishlistItemRepository.getById('wishlist-1'),
      ).thenAnswer((_) async => Success(testItem));
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(poorUser));

      final result = await useCase('wishlist-1');

      expect(result, isA<Failure<WishlistItem>>());
      verifyNever(() => userRepository.grantSilver(any()));
    });

    test('deducts silver and marks item as purchased on success', () async {
      final richUser = AppUserBuilder().withSilverAmount(10000).build();

      when(
        () => wishlistItemRepository.getById('wishlist-1'),
      ).thenAnswer((_) async => Success(testItem));
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(richUser));
      when(
        () => userRepository.grantSilver(-5000),
      ).thenAnswer(
        (_) async => Success(richUser.copyWith(silverAmount: 5000)),
      );
      when(
        () => wishlistItemRepository.update(any()),
      ).thenAnswer(
        (invocation) async =>
            Success(invocation.positionalArguments[0] as WishlistItem),
      );

      final result = await useCase('wishlist-1');

      expect(result, isA<Success<WishlistItem>>());
      final purchased = (result as Success<WishlistItem>).value;
      expect(purchased.status, WishlistItemStatus.purchased);
      expect(purchased.purchasedAt, isNotNull);

      verify(() => userRepository.grantSilver(-5000)).called(1);
      verify(() => wishlistItemRepository.update(any())).called(1);
      verify(
        () => userEventQueuer.queueGrantRewardEvent(
          goldAmount: 0,
          expAmount: 0,
          silverAmount: -5000,
          reason: any(named: 'reason'),
          idempotencyKey: any(named: 'idempotencyKey'),
        ),
      ).called(1);
    });

    test('refunds silver when update to purchased fails', () async {
      final richUser = AppUserBuilder().withSilverAmount(10000).build();

      when(
        () => wishlistItemRepository.getById('wishlist-1'),
      ).thenAnswer((_) async => Success(testItem));
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(richUser));
      when(
        () => userRepository.grantSilver(-5000),
      ).thenAnswer(
        (_) async => Success(richUser.copyWith(silverAmount: 5000)),
      );
      when(
        () => userRepository.grantSilver(5000),
      ).thenAnswer(
        (_) async => Success(richUser),
      );
      when(
        () => wishlistItemRepository.update(any()),
      ).thenAnswer((_) async => const Failure('update failed'));

      final result = await useCase('wishlist-1');

      expect(result, isA<Failure<WishlistItem>>());
      verify(() => userRepository.grantSilver(5000)).called(1);
    });

    test('succeeds with exact silver amount', () async {
      final exactUser = AppUserBuilder().withSilverAmount(5000).build();

      when(
        () => wishlistItemRepository.getById('wishlist-1'),
      ).thenAnswer((_) async => Success(testItem));
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(exactUser));
      when(
        () => userRepository.grantSilver(-5000),
      ).thenAnswer(
        (_) async => Success(exactUser.copyWith(silverAmount: 0)),
      );
      when(
        () => wishlistItemRepository.update(any()),
      ).thenAnswer(
        (invocation) async =>
            Success(invocation.positionalArguments[0] as WishlistItem),
      );

      final result = await useCase('wishlist-1');

      expect(result, isA<Success<WishlistItem>>());
    });
  });
}
