import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_modification_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateHabitUseCase usecase;
  late MockHabitRepository mockHabitRepository;
  late MockHabitUnitRepository mockHabitUnitRepository;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockHabitCompletionLogRepository mockHabitCompletionLogRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockReconcileHabitNotificationsUseCase
  mockReconcileHabitNotificationsUseCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    mockHabitUnitRepository = MockHabitUnitRepository();
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockHabitCompletionLogRepository = MockHabitCompletionLogRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockReconcileHabitNotificationsUseCase =
        MockReconcileHabitNotificationsUseCase();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockReconcileHabitNotificationsUseCase(),
    ).thenAnswer((_) async {});

    usecase = UpdateHabitUseCase(
      mockHabitRepository,
      mockHabitUnitRepository,
      mockHabitIntervalRepository,
      mockHabitCompletionLogRepository,
      mockUnitOfWork,
      mockReconcileHabitNotificationsUseCase,
    );
  });

  group('UpdateHabitUseCase', () {
    group('when updating name only (no interval changes)', () {
      test('returns Success and updates habit', () async {
        // Arrange
        final habit = HabitBuilder().withName('Old Name').withIntervals([
          HabitIntervalBuilder().build(),
        ]).build();
        final dto = HabitModificationDto(
          originalHabit: habit,
          fromNowOn: true,
          name: 'New Name',
        );

        when(
          () => mockHabitRepository.update(any()),
        ).thenAnswer((_) async => Success(habit));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockHabitRepository.update(any())).called(1);
        verifyNever(() => mockHabitIntervalRepository.update(any()));
        verifyNever(() => mockHabitIntervalRepository.create(any()));
      });
    });

    group('when updating with interval changes', () {
      test('returns Success and updates interval', () async {
        // Arrange
        final interval = HabitIntervalBuilder()
            .withCreatedAt(DateTime(2025, 6, 15))
            .build();
        final habit = HabitBuilder().withIntervals([interval]).build();
        final dto = HabitModificationDto(
          originalHabit: habit,
          fromNowOn: true,
          completionGoal: 5,
        );

        when(
          () => mockHabitIntervalRepository.update(any()),
        ).thenAnswer((_) async => Success(interval));
        when(
          () => mockHabitIntervalRepository.create(any()),
        ).thenAnswer((_) async => Success(interval));
        when(
          () => mockHabitRepository.update(any()),
        ).thenAnswer((_) async => Success(habit));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockHabitRepository.update(any())).called(1);
      });
    });

    group('when merging duplicate intervals', () {
      // Wednesday June 18, 2025 (week starts Monday June 16)
      final testDate = DateTime(2025, 6, 18);

      test(
        'reassigns completion logs to surviving interval before deletion',
        () async {
          MockableDate.setTestNow(testDate);
          addTearDown(MockableDate.resetTestNow);

          // current started this Monday so it was not active last Sunday,
          // which triggers the update-current-interval path
          final previousInterval = HabitIntervalBuilder()
              .withId('prev-interval')
              .withGoalIntervalType(GoalIntervalType.perWeek)
              .withCompletionGoal(5)
              .withEndDate(DateTime(2025, 6, 15)) // ended last Sunday
              .withCreatedAt(DateTime(2025, 6, 2))
              .build();
          final currentInterval = HabitIntervalBuilder()
              .withId('current-interval')
              .withGoalIntervalType(GoalIntervalType.perWeek)
              .withCompletionGoal(3) // different goal, will be changed back
              .withStartDate(DateTime(2025, 6, 16)) // started this Monday
              .withCreatedAt(DateTime(2025, 6, 16))
              .build();
          final habit = HabitBuilder().withIntervals([
            previousInterval,
            currentInterval,
          ]).build();

          // dto changes goal back to 5 so it matches the previous interval
          final dto = HabitModificationDto(
            originalHabit: habit,
            fromNowOn: false,
            completionGoal: 5,
          );

          when(
            () => mockHabitIntervalRepository.update(any()),
          ).thenAnswer((_) async => Success(previousInterval));
          when(
            () => mockHabitCompletionLogRepository.reassignInterval(
              fromIntervalId: any(named: 'fromIntervalId'),
              toIntervalId: any(named: 'toIntervalId'),
            ),
          ).thenAnswer((_) async => const Success(null));
          when(
            () => mockHabitIntervalRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));
          when(
            () => mockHabitRepository.update(any()),
          ).thenAnswer((_) async => Success(habit));

          final result = await usecase(dto);

          expect(result, isA<Success<void>>());
          verify(
            () => mockHabitCompletionLogRepository.reassignInterval(
              fromIntervalId: 'current-interval',
              toIntervalId: 'prev-interval',
            ),
          ).called(1);
          verify(
            () => mockHabitIntervalRepository.delete('current-interval'),
          ).called(1);
        },
      );
    });

    group('when habit update fails', () {
      test('returns Failure', () async {
        // Arrange
        final habit = HabitBuilder().withIntervals([
          HabitIntervalBuilder().build(),
        ]).build();
        final dto = HabitModificationDto(
          originalHabit: habit,
          fromNowOn: true,
          name: 'New Name',
        );

        when(
          () => mockHabitRepository.update(any()),
        ).thenAnswer((_) async => const Failure('update error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    group('when DTO omits stat fields', () {
      test('preserves all stat values from originalHabit', () async {
        // Arrange
        final habit = HabitBuilder()
            .withStatStrength(5)
            .withStatIntelligence(10)
            .withStatSocial(15)
            .withStatVitality(20)
            .withStatClarity(25)
            .withStatCharisma(30)
            .withStatWillpower(35)
            .withIntervals([HabitIntervalBuilder().build()])
            .build();

        final dto = HabitModificationDto(
          originalHabit: habit,
          fromNowOn: true,
          name: 'Updated Name',
        );

        when(
          () => mockHabitRepository.update(any()),
        ).thenAnswer((_) async => Success(habit));

        // Act
        await usecase(dto);

        // Assert
        final captured = verify(
          () => mockHabitRepository.update(captureAny()),
        ).captured;
        final updatedHabit = captured.first as Habit;

        expect(updatedHabit.statStrength, 5);
        expect(updatedHabit.statIntelligence, 10);
        expect(updatedHabit.statSocial, 15);
        expect(updatedHabit.statVitality, 20);
        expect(updatedHabit.statClarity, 25);
        expect(updatedHabit.statCharisma, 30);
        expect(updatedHabit.statWillpower, 35);
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        final habit = HabitBuilder().withIntervals([
          HabitIntervalBuilder().build(),
        ]).build();
        final dto = HabitModificationDto(
          originalHabit: habit,
          fromNowOn: true,
          name: 'New Name',
        );

        when(
          () => mockHabitRepository.update(any()),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });

    // a missing endDate in the dto must not un-retire the habit
    group('endDate preservation', () {
      test(
        'DTO without endDate and clearEndDate=false preserves existing endDate',
        () async {
          final existing = DateTime(2025, 12, 31);
          final habit = HabitBuilder().withEndDate(existing).withIntervals([
            HabitIntervalBuilder().build(),
          ]).build();
          final dto = HabitModificationDto(
            originalHabit: habit,
            fromNowOn: true,
            name: 'Renamed',
          );

          when(
            () => mockHabitRepository.update(captureAny()),
          ).thenAnswer((_) async => Success(habit));

          await usecase(dto);

          final captured =
              verify(
                    () => mockHabitRepository.update(captureAny()),
                  ).captured.single
                  as Habit;
          expect(
            captured.endDate,
            existing,
            reason:
                'An unrelated update (name only) must NOT clear the '
                'retirement marker.',
          );
        },
      );

      test('clearEndDate=true un-retires the habit', () async {
        final habit = HabitBuilder()
            .withEndDate(DateTime(2025, 12, 31))
            .withIntervals([HabitIntervalBuilder().build()])
            .build();
        final dto = HabitModificationDto(
          originalHabit: habit,
          fromNowOn: true,
          clearEndDate: true,
        );

        when(
          () => mockHabitRepository.update(captureAny()),
        ).thenAnswer((_) async => Success(habit));

        await usecase(dto);

        final captured =
            verify(
                  () => mockHabitRepository.update(captureAny()),
                ).captured.single
                as Habit;
        expect(captured.endDate, isNull);
      });

      test('DTO with a new endDate sets it', () async {
        final habit = HabitBuilder().withIntervals([
          HabitIntervalBuilder().build(),
        ]).build();
        final newEnd = DateTime(2026, 6);
        final dto = HabitModificationDto(
          originalHabit: habit,
          fromNowOn: true,
          endDate: newEnd,
        );

        when(
          () => mockHabitRepository.update(captureAny()),
        ).thenAnswer((_) async => Success(habit));

        await usecase(dto);

        final captured =
            verify(
                  () => mockHabitRepository.update(captureAny()),
                ).captured.single
                as Habit;
        expect(captured.endDate, newEnd);
      });
    });

    // habitUnit and goalUnit are independent, log unit can differ from goal unit
    group('unit changes across intervals', () {
      final minutesUnit = HabitUnitBuilder()
          .withId('unit-min')
          .withName('min')
          .withUnitType(UnitType.time)
          .build();
      final hoursUnit = HabitUnitBuilder()
          .withId('unit-hr')
          .withName('hr')
          .withUnitType(UnitType.time)
          .build();
      final gramsUnit = HabitUnitBuilder()
          .withId('unit-g')
          .withName('g')
          .withUnitType(UnitType.weight)
          .build();
      final kgUnit = HabitUnitBuilder()
          .withId('unit-kg')
          .withName('kg')
          .withUnitType(UnitType.weight)
          .build();

      HabitInterval captureCreatedInterval() {
        final captured = verify(
          () => mockHabitIntervalRepository.create(captureAny()),
        ).captured;
        expect(captured, hasLength(1));
        return captured.single as HabitInterval;
      }

      // picks one update call by interval id when the path makes several
      HabitInterval captureUpdatedIntervalWithId(String id) {
        final captured = verify(
          () => mockHabitIntervalRepository.update(captureAny()),
        ).captured.cast<HabitInterval>();
        final match = captured.where((interval) => interval.id == id);
        expect(
          match,
          hasLength(1),
          reason:
              'Expected exactly one update() call for interval id "$id", got '
              '${captured.map((i) => i.id).toList()}',
        );
        return match.single;
      }

      group('daily, multi-day split (classical flow)', () {
        // current interval was created before today, edit splits via create
        final today = DateTime(2026, 4, 24);
        final intervalCreatedOn = DateTime(2026, 4, 22);

        setUp(() {
          MockableDate.setTestNow(today);
          when(
            () => mockHabitIntervalRepository.update(any()),
          ).thenAnswer((invocation) async {
            final arg = invocation.positionalArguments.first as HabitInterval;
            return Success(arg);
          });
          when(
            () => mockHabitIntervalRepository.create(any()),
          ).thenAnswer((invocation) async {
            final arg = invocation.positionalArguments.first as HabitInterval;
            return Success(arg);
          });
          when(
            () => mockHabitRepository.update(any()),
          ).thenAnswer((_) async => Success(FakeHabit()));
        });

        tearDown(MockableDate.resetTestNow);

        test(
          'changing habit+goal unit writes both new ids to the new interval',
          () async {
            final current = HabitIntervalBuilder()
                .withId('current')
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withCompletionGoal(5)
                .withCreatedAt(intervalCreatedOn)
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                completionGoal: 1,
                habitUnitChoice: ExistingHabitUnit(hoursUnit),
                goalUnitChoice: ExistingHabitUnit(hoursUnit),
              ),
            );

            final created = captureCreatedInterval();
            expect(created.habitUnitId, hoursUnit.id);
            expect(created.goalUnitId, hoursUnit.id);
            expect(created.completionGoal, 1);
          },
        );

        test(
          'changing only the goal unit preserves habit unit (cross-unit)',
          () async {
            // log in grams, goal in kg
            final current = HabitIntervalBuilder()
                .withId('current')
                .withHabitUnitId(gramsUnit.id)
                .withGoalUnitId(gramsUnit.id)
                .withCompletionGoal(2000)
                .withCreatedAt(intervalCreatedOn)
                .build();
            final habit = HabitBuilder().withHabitUnit(gramsUnit).withIntervals(
              [current],
            ).build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                completionGoal: 2,
                goalUnitChoice: ExistingHabitUnit(kgUnit),
              ),
            );

            final created = captureCreatedInterval();
            expect(created.goalUnitId, kgUnit.id);
            expect(created.habitUnitId, gramsUnit.id);
            expect(created.completionGoal, 2);
          },
        );

        test(
          'changing only the habit unit preserves goal unit (cross-unit)',
          () async {
            // goal stays at 2 kg, user switches logging unit to grams
            final current = HabitIntervalBuilder()
                .withId('current')
                .withHabitUnitId(kgUnit.id)
                .withGoalUnitId(kgUnit.id)
                .withCompletionGoal(2)
                .withCreatedAt(intervalCreatedOn)
                .build();
            final habit = HabitBuilder().withHabitUnit(kgUnit).withIntervals([
              current,
            ]).build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                habitUnitChoice: ExistingHabitUnit(gramsUnit),
              ),
            );

            final created = captureCreatedInterval();
            expect(created.habitUnitId, gramsUnit.id);
            expect(created.goalUnitId, kgUnit.id);
            expect(created.completionGoal, 2);
          },
        );

        test(
          'changing only completionGoal leaves both unit ids unchanged',
          () async {
            final current = HabitIntervalBuilder()
                .withId('current')
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withCompletionGoal(15)
                .withCreatedAt(intervalCreatedOn)
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                completionGoal: 150,
              ),
            );

            final created = captureCreatedInterval();
            expect(created.habitUnitId, minutesUnit.id);
            expect(created.goalUnitId, minutesUnit.id);
            expect(created.completionGoal, 150);
          },
        );

        test(
          'CustomHabitUnit for goal creates a new unit and stores its id',
          () async {
            final current = HabitIntervalBuilder()
                .withId('current')
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withCreatedAt(intervalCreatedOn)
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            final createdCustomUnit = HabitUnitBuilder()
                .withId('unit-custom-push-ups')
                .withName('push-ups')
                .withUnitType(UnitType.custom)
                .build();
            when(
              () => mockHabitUnitRepository.create(any()),
            ).thenAnswer((_) async => Success(createdCustomUnit));

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                goalUnitChoice: const CustomHabitUnit('push-ups'),
              ),
            );

            verify(() => mockHabitUnitRepository.create(any())).called(1);
            final created = captureCreatedInterval();
            expect(created.goalUnitId, createdCustomUnit.id);
            expect(created.habitUnitId, minutesUnit.id);
          },
        );

        test(
          'ends the previous interval when a new one is created',
          () async {
            final current = HabitIntervalBuilder()
                .withId('current')
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withCreatedAt(intervalCreatedOn)
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                habitUnitChoice: ExistingHabitUnit(hoursUnit),
                goalUnitChoice: ExistingHabitUnit(hoursUnit),
              ),
            );

            final ended = captureUpdatedIntervalWithId('current');
            expect(ended.endDate, isNotNull);
            // daily intervals end at end of yesterday, new one covers today
            expect(
              ended.endDate!.isBefore(today),
              isTrue,
              reason: 'Old interval should end before today',
            );
          },
        );

        test(
          'updates the habit itself with the new habitUnit',
          () async {
            final current = HabitIntervalBuilder()
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withCreatedAt(intervalCreatedOn)
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                habitUnitChoice: ExistingHabitUnit(hoursUnit),
                goalUnitChoice: ExistingHabitUnit(hoursUnit),
              ),
            );

            final captured = verify(
              () => mockHabitRepository.update(captureAny()),
            ).captured;
            final updatedHabit = captured.single as Habit;
            expect(updatedHabit.habitUnit.id, hoursUnit.id);
          },
        );
      });

      group('same-day quick update (no new interval)', () {
        // current interval was created today, edit writes in place
        final today = DateTime(2026, 4, 24);

        setUp(() {
          MockableDate.setTestNow(today);
          when(
            () => mockHabitIntervalRepository.update(any()),
          ).thenAnswer((invocation) async {
            final arg = invocation.positionalArguments.first as HabitInterval;
            return Success(arg);
          });
          when(
            () => mockHabitRepository.update(any()),
          ).thenAnswer((_) async => Success(FakeHabit()));
        });

        tearDown(MockableDate.resetTestNow);

        test(
          'changing habit+goal unit rewrites both ids on the same interval',
          () async {
            final current = HabitIntervalBuilder()
                .withId('current')
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withCompletionGoal(5)
                .withCreatedAt(today)
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                completionGoal: 1,
                habitUnitChoice: ExistingHabitUnit(hoursUnit),
                goalUnitChoice: ExistingHabitUnit(hoursUnit),
              ),
            );

            verifyNever(() => mockHabitIntervalRepository.create(any()));
            final updated = captureUpdatedIntervalWithId('current');
            expect(updated.habitUnitId, hoursUnit.id);
            expect(updated.goalUnitId, hoursUnit.id);
            expect(updated.completionGoal, 1);
          },
        );

        test(
          'changing only goal unit on same-day interval preserves habit unit',
          () async {
            final current = HabitIntervalBuilder()
                .withId('current')
                .withHabitUnitId(gramsUnit.id)
                .withGoalUnitId(gramsUnit.id)
                .withCreatedAt(today)
                .build();
            final habit = HabitBuilder().withHabitUnit(gramsUnit).withIntervals(
              [current],
            ).build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                goalUnitChoice: ExistingHabitUnit(kgUnit),
              ),
            );

            final updated = captureUpdatedIntervalWithId('current');
            expect(updated.goalUnitId, kgUnit.id);
            expect(updated.habitUnitId, gramsUnit.id);
          },
        );
      });

      group('weekly interval', () {
        // wednesday, week starts monday 2026-04-20
        final wednesday = DateTime(2026, 4, 22);
        final intervalCreatedTwoWeeksAgo = DateTime(2026, 4, 8);

        setUp(() {
          MockableDate.setTestNow(wednesday);
          when(
            () => mockHabitIntervalRepository.update(any()),
          ).thenAnswer((invocation) async {
            final arg = invocation.positionalArguments.first as HabitInterval;
            return Success(arg);
          });
          when(
            () => mockHabitIntervalRepository.create(any()),
          ).thenAnswer((invocation) async {
            final arg = invocation.positionalArguments.first as HabitInterval;
            return Success(arg);
          });
          when(
            () => mockHabitRepository.update(any()),
          ).thenAnswer((_) async => Success(FakeHabit()));
        });

        tearDown(MockableDate.resetTestNow);

        test(
          'fromNowOn=true unit change creates new interval with new units',
          () async {
            final current = HabitIntervalBuilder()
                .withId('current')
                .withGoalIntervalType(GoalIntervalType.perWeek)
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withCreatedAt(intervalCreatedTwoWeeksAgo)
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: true,
                habitUnitChoice: ExistingHabitUnit(hoursUnit),
                goalUnitChoice: ExistingHabitUnit(hoursUnit),
              ),
            );

            final created = captureCreatedInterval();
            expect(created.habitUnitId, hoursUnit.id);
            expect(created.goalUnitId, hoursUnit.id);
            expect(created.goalIntervalType, GoalIntervalType.perWeek);
          },
        );

        test(
          'fromNowOn=false, current active last week: split and new carries new units',
          () async {
            // current was active last sunday so it gets ended and split
            final current = HabitIntervalBuilder()
                .withId('current')
                .withGoalIntervalType(GoalIntervalType.perWeek)
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withStartDate(intervalCreatedTwoWeeksAgo)
                .withCreatedAt(intervalCreatedTwoWeeksAgo)
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: false,
                habitUnitChoice: ExistingHabitUnit(hoursUnit),
                goalUnitChoice: ExistingHabitUnit(hoursUnit),
              ),
            );

            final created = captureCreatedInterval();
            expect(created.habitUnitId, hoursUnit.id);
            expect(created.goalUnitId, hoursUnit.id);
          },
        );

        test(
          'fromNowOn=false, current NOT active last week: updates current in place with new units',
          () async {
            // current started this monday so it updates in place
            final current = HabitIntervalBuilder()
                .withId('current')
                .withGoalIntervalType(GoalIntervalType.perWeek)
                .withHabitUnitId(minutesUnit.id)
                .withGoalUnitId(minutesUnit.id)
                .withStartDate(DateTime(2026, 4, 20)) // Monday this week
                .withCreatedAt(DateTime(2026, 4, 20))
                .build();
            final habit = HabitBuilder()
                .withHabitUnit(minutesUnit)
                .withIntervals([current])
                .build();

            await usecase(
              HabitModificationDto(
                originalHabit: habit,
                fromNowOn: false,
                habitUnitChoice: ExistingHabitUnit(hoursUnit),
                goalUnitChoice: ExistingHabitUnit(hoursUnit),
              ),
            );

            verifyNever(() => mockHabitIntervalRepository.create(any()));
            final updated = captureUpdatedIntervalWithId('current');
            expect(updated.habitUnitId, hoursUnit.id);
            expect(updated.goalUnitId, hoursUnit.id);
          },
        );
      });
    });
  });
}
