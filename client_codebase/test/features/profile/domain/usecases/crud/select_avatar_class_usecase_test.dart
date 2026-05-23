import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/profile/domain/usecases/crud/select_avatar_class_usecase.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late SelectAvatarClassUseCase useCase;
  late MockUserRepository mockUserRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockRemoteDbDataSource mockRemoteDbDataSource;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(AppUserBuilder().build());
    registerFallbackValue(AvatarClass.knight);
    registerFallbackValue(
      const AnalyticsEvent.avatarClassSelected(avatarClass: 'knight'),
    );
    registerFallbackValue(
      const IdentityAttributesContainer(
        armor: 0,
        strength: 0,
        intelligence: 0,
        speed: 0,
        luck: 0,
        vitality: 0,
      ),
    );
  });

  setUp(() {
    mockUserRepository = MockUserRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockRemoteDbDataSource = MockRemoteDbDataSource();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockAnalyticsService.setUserProperty(
        name: any(named: 'name'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {});

    useCase = SelectAvatarClassUseCase(
      mockUserRepository,
      mockAnalyticsService,
      mockRemoteDbDataSource,
    );
  });

  group('SelectAvatarClassUseCase', () {
    for (final avatarClass in AvatarClass.values) {
      test('sets $avatarClass with correct initial stats', () async {
        final currentUser = AppUserBuilder()
            .withId('user-1')
            .build()
            .copyWith(
              avatarClass: null,
              armor: 0,
              strength: 0,
              intelligence: 0,
              speed: 0,
              luck: 0,
              vitality: 0,
            );

        when(
          () => mockRemoteDbDataSource.selectAvatarClass(
            avatarClass: any(named: 'avatarClass'),
            initialStats: any(named: 'initialStats'),
          ),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockUserRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(currentUser));
        when(
          () => mockUserRepository.update(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments.first as AppUser),
        );

        final result = await useCase(avatarClass);

        expect(result, isA<Success<void>>());

        final updatedUser =
            verify(
                  () => mockUserRepository.update(captureAny()),
                ).captured.single
                as AppUser;

        final expectedStats = AvatarStatsService.getInitialStats(avatarClass);
        expect(updatedUser.avatarClass, avatarClass);
        expect(updatedUser.armor, expectedStats.armor);
        expect(updatedUser.strength, expectedStats.strength);
        expect(updatedUser.intelligence, expectedStats.intelligence);
        expect(updatedUser.speed, expectedStats.speed);
        expect(updatedUser.luck, expectedStats.luck);
        expect(updatedUser.vitality, expectedStats.vitality);

        verify(() => mockAnalyticsService.logEvent(any())).called(1);
      });
    }

    test(
      'returns failure when backend rejects (class already selected)',
      () async {
        final currentUser = AppUserBuilder().withId('user-1').build();

        when(
          () => mockUserRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(currentUser));
        when(
          () => mockRemoteDbDataSource.selectAvatarClass(
            avatarClass: any(named: 'avatarClass'),
            initialStats: any(named: 'initialStats'),
          ),
        ).thenAnswer(
          (_) async => const Failure(
            'Avatar class already selected',
            errorCode: ApiErrorCode.avatarClassAlreadySelected,
          ),
        );

        final result = await useCase(AvatarClass.knight);

        expect(result, isA<Failure<void>>());
        verify(() => mockUserRepository.getCurrentUser()).called(1);
        verifyNever(() => mockUserRepository.update(any()));
        verifyNever(() => mockAnalyticsService.logEvent(any()));
      },
    );

    test('returns failure when no current user exists', () async {
      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase(AvatarClass.knight);

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockUserRepository.update(any()));
      verifyNever(() => mockAnalyticsService.logEvent(any()));
    });

    test('returns failure when getCurrentUser fails', () async {
      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Failure('repo error'));

      final result = await useCase(AvatarClass.wizard);

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockUserRepository.update(any()));
      verifyNever(() => mockAnalyticsService.logEvent(any()));
    });

    test('returns failure when update fails', () async {
      final currentUser = AppUserBuilder()
          .withId('user-1')
          .build()
          .copyWith(
            avatarClass: null,
          );

      when(
        () => mockRemoteDbDataSource.selectAvatarClass(
          avatarClass: any(named: 'avatarClass'),
          initialStats: any(named: 'initialStats'),
        ),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(currentUser));
      when(
        () => mockUserRepository.update(any()),
      ).thenAnswer((_) async => const Failure('update failed'));

      final result = await useCase(AvatarClass.archer);

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockAnalyticsService.logEvent(any()));
    });
  });
}
