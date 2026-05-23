import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/crud/create_goal_with_milestones_usecase.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_wizard_submission_dto.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late CreateGoalWithMilestonesUsecase usecase;
  late MockGoalRepository mockGoalRepository;
  late MockTimePeriodRepository mockTimePeriodRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;
  late MockReconcileRetrospectionNotificationsUseCase mockReconcile;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockGoalRepository = MockGoalRepository();
    mockTimePeriodRepository = MockTimePeriodRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    mockReconcile = MockReconcileRetrospectionNotificationsUseCase();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => mockReconcile(),
    ).thenAnswer((_) async {});
    when(() => mockReconcile()).thenAnswer((_) async {});
    when(
      () => mockTimePeriodRepository.handleTimePeriodInitialization(
        timePeriodType: any(named: 'timePeriodType'),
        timePeriodValue: any(named: 'timePeriodValue'),
      ),
    ).thenAnswer((_) async => Success(TimePeriodBuilder().build()));
    when(
      () => mockGoalRepository.create(any()),
    ).thenAnswer((_) async => Success(GoalBuilder().build()));

    usecase = CreateGoalWithMilestonesUsecase(
      mockGoalRepository,
      mockTimePeriodRepository,
      mockUnitOfWork,
      mockAnalyticsService,
      mockCompleteChecklistItemUseCase,
      mockReconcile,
    );
  });

  GoalWizardSubmissionDto buildDto({
    String goalName = 'Learn Flutter',
    String goalDescription = 'Master Flutter development',
    String? motivation = 'Career growth',
    String? desiredOutcome = 'Build production apps',
    TimePeriodType periodType = TimePeriodType.month,
    int durationCount = 3,
    DateTime? startDate,
    DateTime? deadline,
    List<MilestoneSubmissionDto>? milestones,
    bool weeklyRetrospectionEnabled = false,
    bool monthlyRetrospectionEnabled = true,
    int? reflectionReminderMinuteOfDay,
  }) {
    return GoalWizardSubmissionDto(
      goalName: goalName,
      goalDescription: goalDescription,
      motivation: motivation,
      desiredOutcome: desiredOutcome,
      periodType: periodType,
      durationCount: durationCount,
      startDate: startDate ?? DateTime(2026, 3),
      deadline: deadline ?? DateTime(2026, 5, 31),
      milestones:
          milestones ??
          [
            MilestoneSubmissionDto(
              name: 'March 2026',
              description: '',
              periodType: TimePeriodType.month,
              periodStart: DateTime(2026, 3),
              sortOrder: 0,
            ),
            MilestoneSubmissionDto(
              name: 'Setup phase',
              description: 'Get everything ready',
              periodType: TimePeriodType.month,
              periodStart: DateTime(2026, 4),
              sortOrder: 1,
            ),
          ],
      weeklyRetrospectionEnabled: weeklyRetrospectionEnabled,
      monthlyRetrospectionEnabled: monthlyRetrospectionEnabled,
      reflectionReminderMinuteOfDay: reflectionReminderMinuteOfDay,
    );
  }

  group('CreateGoalWithMilestonesUsecase', () {
    test('returns Success with root goal ID', () async {
      final dto = buildDto();

      final result = await usecase(dto);

      expect(result, isA<Success<String>>());
      expect(result.getValue(), isNotNull);
      expect(result.getValue()!.isNotEmpty, isTrue);
    });

    test('creates root goal with correct fields', () async {
      Goal? capturedRootGoal;
      when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
        final goal = inv.positionalArguments[0] as Goal;
        capturedRootGoal ??= goal;
        return Future.value(Success(goal));
      });

      final dto = buildDto(
        goalName: 'Run a marathon',
        goalDescription: 'Complete a full marathon',
        motivation: 'Health and fitness',
        desiredOutcome: 'Finish in under 4 hours',
      );

      await usecase(dto);

      expect(capturedRootGoal, isNotNull);
      expect(capturedRootGoal!.name, 'Run a marathon');
      expect(capturedRootGoal!.description, 'Complete a full marathon');
      expect(capturedRootGoal!.motivation, 'Health and fitness');
      expect(capturedRootGoal!.desiredOutcome, 'Finish in under 4 hours');
      expect(capturedRootGoal!.isRootParent, isTrue);
      expect(capturedRootGoal!.monthlyRetrospectionEnabled, isTrue);
      expect(capturedRootGoal!.deadline, isNotNull);
      expect(capturedRootGoal!.allowUnorderedCompletion, isTrue);
      expect(capturedRootGoal!.parentGoal, isNull);
    });

    test('sets isRootParent false for single-period goals', () async {
      Goal? capturedRootGoal;
      when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
        final goal = inv.positionalArguments[0] as Goal;
        capturedRootGoal ??= goal;
        return Future.value(Success(goal));
      });

      final dto = buildDto(durationCount: 1);

      await usecase(dto);

      expect(capturedRootGoal!.isRootParent, isFalse);
    });

    test('creates all milestone sub-goals', () async {
      final dto = buildDto();

      await usecase(dto);

      verify(() => mockGoalRepository.create(any())).called(3);
    });

    test('milestone sub-goals use correct name and description', () async {
      final createdGoals = <Goal>[];
      when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
        final goal = inv.positionalArguments[0] as Goal;
        createdGoals.add(goal);
        return Future.value(Success(goal));
      });

      final dto = buildDto();

      await usecase(dto);

      final firstMilestone = createdGoals[1];
      expect(firstMilestone.name, 'March 2026');
      expect(firstMilestone.description, '');

      final secondMilestone = createdGoals[2];
      expect(secondMilestone.name, 'Setup phase');
      expect(secondMilestone.description, 'Get everything ready');
    });

    test('milestone sub-goals reference root as parent', () async {
      final createdGoals = <Goal>[];
      when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
        final goal = inv.positionalArguments[0] as Goal;
        createdGoals.add(goal);
        return Future.value(Success(goal));
      });

      final dto = buildDto();

      await usecase(dto);

      final rootId = createdGoals[0].id;
      final firstMilestone = createdGoals[1];
      final secondMilestone = createdGoals[2];

      expect(firstMilestone.parentGoal, isNotNull);
      expect(firstMilestone.parentGoal!.id, rootId);
      expect(secondMilestone.parentGoal!.id, rootId);
    });

    test('milestone sub-goals have correct sort order', () async {
      final createdGoals = <Goal>[];
      when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
        final goal = inv.positionalArguments[0] as Goal;
        createdGoals.add(goal);
        return Future.value(Success(goal));
      });

      final dto = buildDto();

      await usecase(dto);

      expect(createdGoals[1].sortOrder, 0);
      expect(createdGoals[2].sortOrder, 1);
    });

    test('initializes time period for root and each milestone', () async {
      final dto = buildDto();

      await usecase(dto);

      verify(
        () => mockTimePeriodRepository.handleTimePeriodInitialization(
          timePeriodType: any(named: 'timePeriodType'),
          timePeriodValue: any(named: 'timePeriodValue'),
        ),
      ).called(3);
    });

    test('nullifies empty motivation and desiredOutcome strings', () async {
      Goal? capturedRootGoal;
      when(() => mockGoalRepository.create(any())).thenAnswer((inv) {
        final goal = inv.positionalArguments[0] as Goal;
        capturedRootGoal ??= goal;
        return Future.value(Success(goal));
      });

      final dto = buildDto(
        motivation: '   ',
        desiredOutcome: '',
      );

      await usecase(dto);

      expect(capturedRootGoal!.motivation, isNull);
      expect(capturedRootGoal!.desiredOutcome, isNull);
    });

    test('returns Failure when goal repository create fails', () async {
      when(
        () => mockGoalRepository.create(any()),
      ).thenAnswer((_) async => const Failure('Create failed'));

      final dto = buildDto();

      final result = await usecase(dto);

      expect(result, isA<Failure<String>>());
    });

    test('returns Failure when time period initialization fails', () async {
      when(
        () => mockTimePeriodRepository.handleTimePeriodInitialization(
          timePeriodType: any(named: 'timePeriodType'),
          timePeriodValue: any(named: 'timePeriodValue'),
        ),
      ).thenAnswer((_) async => const Failure('Period init failed'));

      final dto = buildDto();

      final result = await usecase(dto);

      expect(result, isA<Failure<String>>());
    });

    test('fires analytics and checklist events on success', () async {
      final dto = buildDto();

      await usecase(dto);

      verify(() => mockAnalyticsService.logEvent(any())).called(1);
      verify(() => mockCompleteChecklistItemUseCase(any())).called(1);
    });

    test('reconciles retrospection notifications on success', () async {
      final dto = buildDto();

      await usecase(dto);

      verify(
        () => mockReconcile(),
      ).called(1);
    });

    test('creates only root goal when milestones list is empty', () async {
      final dto = buildDto(milestones: []);

      await usecase(dto);

      verify(() => mockGoalRepository.create(any())).called(1);
    });
  });
}
