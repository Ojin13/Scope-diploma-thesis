import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/all_habit_categories_checker.dart';
import 'package:scope/features/achievements/domain/checkers/decade_goal_checker.dart';
import 'package:scope/features/achievements/domain/checkers/demon_slayer_checker.dart';
import 'package:scope/features/achievements/domain/checkers/habit_streak_checker.dart';
import 'package:scope/features/achievements/domain/checkers/max_all_stats_checker.dart';
import 'package:scope/features/achievements/domain/checkers/zero_all_stats_checker.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope/features/achievements/domain/services/achievement_check_service.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/achievements/achievement_category.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late AchievementCheckService service;
  late MockUserAchievementRepository mockUserAchievementRepository;
  late MockAchievementDefinitionRepository mockAchievementDefinitionRepository;
  late MockUserRepository mockUserRepository;
  late MockUserEventQueuer mockUserEventQueuer;
  late MockAnalyticsService mockAnalyticsService;

  final testDate = DateTime(2025, 6, 18);

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      const AnalyticsEvent.achievementUnlocked(
        achievementId: '',
        category: AchievementCategory.habits,
      ),
    );
  });

  setUp(() {
    MockableDate.setTestNow(testDate);
    mockUserAchievementRepository = MockUserAchievementRepository();
    mockAchievementDefinitionRepository = MockAchievementDefinitionRepository();
    mockUserRepository = MockUserRepository();
    mockUserEventQueuer = MockUserEventQueuer();
    mockAnalyticsService = MockAnalyticsService();
    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async {});

    service = AchievementCheckService(
      mockUserAchievementRepository,
      mockAchievementDefinitionRepository,
      mockUserRepository,
      [
        MaxAllStatsChecker(),
        ZeroAllStatsChecker(),
        DemonSlayerChecker(),
        AllHabitCategoriesChecker(),
        DecadeGoalChecker(),
        HabitStreakChecker(
          definitionId: DefaultDbData.achievementHabitStreak7Id,
          requiredStreak: 7,
        ),
        HabitStreakChecker(
          definitionId: DefaultDbData.achievementHabitStreak14Id,
          requiredStreak: 14,
        ),
        HabitStreakChecker(
          definitionId: DefaultDbData.achievementHabitStreak31Id,
          requiredStreak: 31,
        ),
        HabitStreakChecker(
          definitionId: DefaultDbData.achievementHabitStreak100Id,
          requiredStreak: 100,
        ),
        HabitStreakChecker(
          definitionId: DefaultDbData.achievementHabitStreak365Id,
          requiredStreak: 365,
        ),
      ],
      mockUserEventQueuer,
      mockAnalyticsService,
    );
  });

  tearDown(MockableDate.resetTestNow);

  AchievementDefinition buildDefinition({
    required String id,
    String name = 'Test',
    String description = 'Test description',
    int goldReward = 50,
    int expReward = 0,
    bool isSecret = false,
    AchievementCategory category = AchievementCategory.stats,
  }) {
    return AchievementDefinition(
      id: id,
      name: name,
      description: description,
      imagePath: 'assets/achievements/$id.png',
      expReward: expReward,
      goldReward: goldReward,
      isSecret: isSecret,
      category: category,
      isDeleted: false,
    );
  }

  void stubSuccessfulUnlock(String definitionId) {
    when(
      () => mockUserAchievementRepository.hasBeenUnlocked(definitionId),
    ).thenAnswer((_) async => const Success(false));
    when(() => mockUserAchievementRepository.create(any())).thenAnswer(
      (invocation) async {
        final achievement =
            invocation.positionalArguments[0] as UserAchievement;
        return Success(achievement);
      },
    );
    when(
      () => mockAchievementDefinitionRepository.getById(definitionId),
    ).thenAnswer(
      (_) async => Success(buildDefinition(id: definitionId)),
    );
    when(
      () => mockUserRepository.grantGold(any()),
    ).thenAnswer((_) async => Success(AppUserBuilder().build()));
  }

  group('checkAchievements', () {
    test('triggers max_all_stats when all stats are at 100', () async {
      // Arrange
      stubSuccessfulUnlock(DefaultDbData.achievementMaxAllStatsId);
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 100,
          intelligence: 100,
          social: 100,
          vitality: 100,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, hasLength(1));
      expect(result.first.id, DefaultDbData.achievementMaxAllStatsId);
      verify(
        () => mockUserAchievementRepository.hasBeenUnlocked(
          DefaultDbData.achievementMaxAllStatsId,
        ),
      ).called(1);
    });

    test('triggers max_all_stats when all stats are above 100', () async {
      // Arrange
      stubSuccessfulUnlock(DefaultDbData.achievementMaxAllStatsId);
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 150,
          intelligence: 200,
          social: 100,
          vitality: 120,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, hasLength(1));
      expect(result.first.id, DefaultDbData.achievementMaxAllStatsId);
    });

    test('does not trigger max_all_stats when any stat is below 100', () async {
      // Arrange
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 100,
          intelligence: 99,
          social: 100,
          vitality: 100,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, isEmpty);
      verifyNever(
        () => mockUserAchievementRepository.hasBeenUnlocked(
          DefaultDbData.achievementMaxAllStatsId,
        ),
      );
    });

    test('triggers zero_all_stats when all stats are at 0', () async {
      // Arrange
      stubSuccessfulUnlock(DefaultDbData.achievementZeroAllStatsId);
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 0,
          intelligence: 0,
          social: 0,
          vitality: 0,
          clarity: 0,
          charisma: 0,
          willpower: 0,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, hasLength(1));
      expect(result.first.id, DefaultDbData.achievementZeroAllStatsId);
    });

    test('triggers zero_all_stats when all stats are below 0', () async {
      // Arrange
      stubSuccessfulUnlock(DefaultDbData.achievementZeroAllStatsId);
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: -5,
          intelligence: -10,
          social: 0,
          vitality: -1,
          clarity: -100,
          charisma: 0,
          willpower: -50,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, hasLength(1));
      expect(result.first.id, DefaultDbData.achievementZeroAllStatsId);
    });

    test('does not trigger zero_all_stats when any stat is above 0', () async {
      // Arrange
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 0,
          intelligence: 0,
          social: 1,
          vitality: 0,
          clarity: 0,
          charisma: 0,
          willpower: 0,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, isEmpty);
      verifyNever(
        () => mockUserAchievementRepository.hasBeenUnlocked(
          DefaultDbData.achievementZeroAllStatsId,
        ),
      );
    });

    test('does not trigger any achievement with mixed stats', () async {
      // Arrange
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 50,
          intelligence: 75,
          social: 30,
          vitality: 90,
          clarity: 60,
          charisma: 45,
          willpower: 55,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, isEmpty);
    });

    test('grants gold on unlock', () async {
      // Arrange
      const goldReward = 50;
      stubSuccessfulUnlock(
        DefaultDbData.achievementMaxAllStatsId,
      );
      when(
        () => mockAchievementDefinitionRepository.getById(
          DefaultDbData.achievementMaxAllStatsId,
        ),
      ).thenAnswer(
        (_) async => Success(
          buildDefinition(
            id: DefaultDbData.achievementMaxAllStatsId,
          ),
        ),
      );

      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 100,
          intelligence: 100,
          social: 100,
          vitality: 100,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      // Act
      await service.checkAchievements(trigger);

      // Assert
      verify(() => mockUserRepository.grantGold(goldReward)).called(1);
    });

    test('skips already unlocked achievement', () async {
      // Arrange
      when(
        () => mockUserAchievementRepository.hasBeenUnlocked(
          DefaultDbData.achievementMaxAllStatsId,
        ),
      ).thenAnswer((_) async => const Success(true));
      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 100,
          intelligence: 100,
          social: 100,
          vitality: 100,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, isEmpty);
      verifyNever(() => mockUserAchievementRepository.create(any()));
      verifyNever(() => mockUserRepository.grantGold(any()));
    });

    test('does not grant gold when definition has zero gold reward', () async {
      // Arrange
      stubSuccessfulUnlock(
        DefaultDbData.achievementMaxAllStatsId,
      );
      when(
        () => mockAchievementDefinitionRepository.getById(
          DefaultDbData.achievementMaxAllStatsId,
        ),
      ).thenAnswer(
        (_) async => Success(
          buildDefinition(
            id: DefaultDbData.achievementMaxAllStatsId,
            goldReward: 0,
          ),
        ),
      );

      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 100,
          intelligence: 100,
          social: 100,
          vitality: 100,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      // Act
      await service.checkAchievements(trigger);

      // Assert
      verifyNever(() => mockUserRepository.grantGold(any()));
    });

    test('returns empty list when create fails', () async {
      // Arrange
      when(
        () => mockUserAchievementRepository.hasBeenUnlocked(any()),
      ).thenAnswer((_) async => const Success(false));
      when(
        () => mockUserAchievementRepository.create(any()),
      ).thenAnswer((_) async => const Failure('create failed'));

      final trigger = AchievementTrigger.statsChanged(
        RealLifeStats(
          strength: 100,
          intelligence: 100,
          social: 100,
          vitality: 100,
          clarity: 100,
          charisma: 100,
          willpower: 100,
        ),
      );

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, isEmpty);
      verifyNever(() => mockUserRepository.grantGold(any()));
    });

    test('unlocks demon_slayer via habitDataChanged trigger', () async {
      // Arrange
      stubSuccessfulUnlock(DefaultDbData.achievementDemonSlayerId);
      final trigger = AchievementTrigger.habitDataChanged([
        HabitBuilder().asBadHabit().withHpPercentage(0).build(),
      ]);

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      expect(result, hasLength(1));
      expect(result.first.id, DefaultDbData.achievementDemonSlayerId);
    });

    test('unlocks habit_streak_7 via habitDataChanged trigger', () async {
      // Arrange
      stubSuccessfulUnlock(DefaultDbData.achievementHabitStreak7Id);

      final intervalStartDate = DateTime(2025, 6);
      final logs = List.generate(7, (i) {
        final day = testDate.subtract(Duration(days: 6 - i));
        return HabitCompletionLogBuilder()
            .withId('log-$i')
            .withLogTime(day)
            .withLogValue(1)
            .build();
      });

      final habit = HabitBuilder()
          .withStartDate(intervalStartDate)
          .withIntervals([
            HabitIntervalBuilder().withStartDate(intervalStartDate).build(),
          ])
          .withCompletionLogs(logs)
          .build();

      final trigger = AchievementTrigger.habitDataChanged([habit]);

      // Act
      final result = await service.checkAchievements(trigger);

      // Assert
      final streakResults = result.where(
        (d) => d.id == DefaultDbData.achievementHabitStreak7Id,
      );
      expect(streakResults, hasLength(1));
    });
  });
}
