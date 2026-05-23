import 'package:flutter_test/flutter_test.dart';
import 'package:scope/app/sync/adapters/sync_adapters.dart';
import 'package:scope_core/layers/data/remote/dto/sync/response/sync_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/users/user_dto.dart';

import '../../helpers/test_helpers.dart';

void main() {
  setUpAll(initTestEnvironment);

  group('UserSyncAdapter', () {
    test('sendsToServer is false (user data uses dedicated endpoints)', () {
      expect(UserSyncAdapter().sendsToServer, isFalse);
    });

    test('applyFilter always returns empty list', () {
      final adapter = UserSyncAdapter();
      final users = [
        AppUserBuilder().withId('user-1').build(),
        AppUserBuilder().withId('user-2').build(),
      ];

      final filtered = adapter.applyFilter(users);

      expect(filtered, isEmpty);
    });

    test('convertToDtos always returns empty list', () async {
      final adapter = UserSyncAdapter();
      final users = [AppUserBuilder().withId('user-1').build()];

      final dtos = await adapter.convertToDtos(users, (value) async => value);

      expect(dtos, isEmpty);
    });

    test(
      'extracts and hydrates users from sync response (receive-only)',
      () async {
        final adapter = UserSyncAdapter();
        final userDto = UserDto(
          id: 'user-1',
          userName: 'Player',
          email: 'player@example.com',
          isAnonymous: false,
          goldAmount: 100,
          expAmount: 250,
          armor: 3,
          strength: 4,
          intelligence: 5,
          speed: 6,
          luck: 7,
          vitality: 8,
          isDeleted: false,
          createdAt: DateTime.utc(2025),
          updatedAt: DateTime.utc(2025),
        );

        final response = SyncResponseDto(
          syncedTasks: const [],
          syncedTimePeriods: const [],
          syncedHabitUnits: const [],

          syncedPremadeHabits: const [],
          syncedHabits: const [],
          syncedHabitIntervals: const [],
          syncedHabitCompletionLogs: const [],
          syncedHabitCompletionProjections: const [],
          syncedSoldiers: const [],
          syncedJournalEntries: const [],
          syncedGoals: const [],
          syncedUsers: [userDto],
          syncedGoalHabitConnectors: const [],
          syncedTaskGoalConnectors: const [],
          syncedPremadeGoals: const [],
          syncedPremadeTasks: const [],
          syncedPremadeGoalHabitConnectors: const [],
          syncedProjects: const [],
          syncPerformedAtUtc: DateTime.utc(2025),
        );

        final extracted = adapter.extractFromResponse(response);
        final users = await adapter.convertFromDtos(
          List<UserDto>.from(extracted),
          (value) async => value,
        );

        expect(users, hasLength(1));
        expect(users.first.id, 'user-1');
        expect(users.first.expAmount, 250);
        expect(users.first.armor, 3);
        expect(users.first.strength, 4);
        expect(users.first.intelligence, 5);
        expect(users.first.speed, 6);
        expect(users.first.luck, 7);
        expect(users.first.vitality, 8);
      },
    );
  });
}
