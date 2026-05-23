import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/profile/domain/usecases/crud/apply_avatar_stats_usecase.dart';
import 'package:scope/features/profile/domain/usecases/dto/avatar_stats_allocation_dto.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late ApplyAvatarStatsUseCase useCase;
  late MockUserRepository mockUserRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockUserEventRepository mockUserEventRepository;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockUserRepository = MockUserRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockUserEventRepository = MockUserEventRepository();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockUserEventRepository.create(any()),
    ).thenAnswer(
      (_) async => Success(
        UserEvent(
          id: 'event-id',
          eventType: UserEventType.identityAttributesUpdated,
          eventData: '{}',
          isDeleted: false,
        ),
      ),
    );
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));

    useCase = ApplyAvatarStatsUseCase(
      mockUserRepository,
      mockAnalyticsService,
      mockUserEventRepository,
      mockCompleteChecklistItemUseCase,
    );
  });

  group('ApplyAvatarStatsUseCase', () {
    test('applies valid avatar stats and logs spent points', () async {
      final currentUser = AppUserBuilder()
          .withId('user-1')
          .build()
          .copyWith(
            expAmount: 50,
            armor: 6,
            strength: 3,
            intelligence: 1,
            speed: 2,
            luck: 1,
            vitality: 5,
          );

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(currentUser));
      when(
        () => mockUserRepository.update(any()),
      ).thenAnswer((_) async => Success(currentUser.copyWith(armor: 8)));

      final result = await useCase(
        const AvatarStatsAllocationDto(
          armor: 8,
          strength: 3,
          intelligence: 1,
          speed: 2,
          luck: 1,
          vitality: 5,
        ),
      );

      expect(result, isA<Success<void>>());

      final updatedUser =
          verify(
                () => mockUserRepository.update(captureAny()),
              ).captured.single
              as AppUser;
      expect(updatedUser.armor, 8);

      final analyticsEvent =
          verify(
                () => mockAnalyticsService.logEvent(captureAny()),
              ).captured.single
              as AnalyticsEvent;
      expect(analyticsEvent, isA<AvatarStatsAllocatedEvent>());
      expect((analyticsEvent as AvatarStatsAllocatedEvent).pointsSpent, 2);

      final userEvent =
          verify(
                () => mockUserEventRepository.create(captureAny()),
              ).captured.single
              as UserEvent;
      expect(userEvent.eventType, UserEventType.identityAttributesUpdated);

      verify(
        () => mockCompleteChecklistItemUseCase(
          ChecklistItemType.allocateSoldierSkillPoints,
        ),
      ).called(1);
    });

    test('returns failure when no current user exists', () async {
      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase(
        const AvatarStatsAllocationDto(
          armor: 5,
          strength: 3,
          intelligence: 1,
          speed: 2,
          luck: 1,
          vitality: 5,
        ),
      );

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockUserRepository.update(any()));
      verifyNever(() => mockAnalyticsService.logEvent(any()));
      verifyNever(() => mockUserEventRepository.create(any()));
      verifyNever(() => mockCompleteChecklistItemUseCase(any()));
    });

    test('returns failure when allocation exceeds available points', () async {
      final currentUser = AppUserBuilder()
          .withId('user-1')
          .build()
          .copyWith(
            expAmount: 50,
            armor: 5,
            strength: 3,
            intelligence: 1,
            speed: 2,
            luck: 1,
            vitality: 5,
          );

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(currentUser));

      final result = await useCase(
        const AvatarStatsAllocationDto(
          armor: 9,
          strength: 3,
          intelligence: 1,
          speed: 2,
          luck: 1,
          vitality: 5,
        ),
      );

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockUserRepository.update(any()));
      verifyNever(() => mockAnalyticsService.logEvent(any()));
      verifyNever(() => mockUserEventRepository.create(any()));
      verifyNever(() => mockCompleteChecklistItemUseCase(any()));
    });

    test('returns failure when repository update fails', () async {
      final currentUser = AppUserBuilder()
          .withId('user-1')
          .build()
          .copyWith(
            expAmount: 50,
            armor: 5,
            strength: 3,
            intelligence: 1,
            speed: 2,
            luck: 1,
            vitality: 5,
          );

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(currentUser));
      when(
        () => mockUserRepository.update(any()),
      ).thenAnswer((_) async => const Failure('update failed'));

      final result = await useCase(
        const AvatarStatsAllocationDto(
          armor: 6,
          strength: 3,
          intelligence: 1,
          speed: 2,
          luck: 1,
          vitality: 5,
        ),
      );

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockAnalyticsService.logEvent(any()));
      verifyNever(() => mockUserEventRepository.create(any()));
      verifyNever(() => mockCompleteChecklistItemUseCase(any()));
    });

    test('does not log analytics when points spent is zero', () async {
      final currentUser = AppUserBuilder()
          .withId('user-1')
          .build()
          .copyWith(
            expAmount: 50,
            armor: 5,
            strength: 3,
            intelligence: 1,
            speed: 2,
            luck: 1,
            vitality: 5,
          );

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(currentUser));
      when(
        () => mockUserRepository.update(any()),
      ).thenAnswer((_) async => Success(currentUser));

      final result = await useCase(
        const AvatarStatsAllocationDto(
          armor: 5,
          strength: 3,
          intelligence: 1,
          speed: 2,
          luck: 1,
          vitality: 5,
        ),
      );

      expect(result, isA<Success<void>>());
      verifyNever(() => mockAnalyticsService.logEvent(any()));
      verify(() => mockUserEventRepository.create(any())).called(1);
      verifyNever(() => mockCompleteChecklistItemUseCase(any()));
    });
  });
}
