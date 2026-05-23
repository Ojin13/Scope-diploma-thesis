import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/projects/domain/usecases/crud/delete_project_usecase.dart';
import 'package:scope/features/projects/domain/usecases/dto/delete_project_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late DeleteProjectUsecase usecase;
  late MockProjectRepository mockProjectRepository;
  late MockTaskRepository mockTaskRepository;
  late MockTaskGoalConnectorRepository mockTaskGoalConnectorRepository;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockProjectRepository = MockProjectRepository();
    mockTaskRepository = MockTaskRepository();
    mockTaskGoalConnectorRepository = MockTaskGoalConnectorRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});

    usecase = DeleteProjectUsecase(
      mockProjectRepository,
      mockTaskRepository,
      mockTaskGoalConnectorRepository,
      mockUnitOfWork,
    );
  });

  group('DeleteProjectUsecase', () {
    group('when deletionMode is deleteAll', () {
      test(
        'cleans connectors for tasks and subtasks, then deletes recursively',
        () async {
          // Arrange
          final project = ProjectBuilder().withId('project-1').build();
          final dto = DeleteProjectDto(
            project: project,
            deletionMode: ProjectDeletionMode.deleteAll,
          );

          when(
            () => mockTaskRepository.getTaskIdsByProjectId(any()),
          ).thenAnswer(
            (_) async => const Success(['task-1', 'task-2']),
          );
          when(
            () => mockTaskRepository.getAllDescendantIds(any()),
          ).thenAnswer(
            (_) async => const Success(['sub-1', 'sub-2']),
          );
          when(
            () => mockTaskGoalConnectorRepository.removeAllByTaskIds(any()),
          ).thenAnswer((_) async => const Success(null));
          when(
            () => mockTaskRepository.deleteByIdsWithSubtasks(any()),
          ).thenAnswer((_) async => const Success(null));
          when(
            () => mockProjectRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));

          // Act
          final result = await usecase(dto);

          // Assert
          expect(result, isA<Success<void>>());
          verify(
            () => mockTaskRepository.getTaskIdsByProjectId('project-1'),
          ).called(1);
          verify(
            () => mockTaskRepository.getAllDescendantIds(['task-1', 'task-2']),
          ).called(1);
          verify(
            () => mockTaskGoalConnectorRepository.removeAllByTaskIds(
              ['task-1', 'task-2', 'sub-1', 'sub-2'],
            ),
          ).called(1);
          verify(
            () => mockTaskRepository.deleteByIdsWithSubtasks([
              'task-1',
              'task-2',
            ]),
          ).called(1);
          verify(() => mockProjectRepository.delete('project-1')).called(1);
        },
      );

      test('skips cleanup when project has no tasks', () async {
        // Arrange
        final project = ProjectBuilder().withId('project-1').build();
        final dto = DeleteProjectDto(
          project: project,
          deletionMode: ProjectDeletionMode.deleteAll,
        );

        when(
          () => mockTaskRepository.getTaskIdsByProjectId(any()),
        ).thenAnswer((_) async => const Success([]));
        when(
          () => mockProjectRepository.delete(any()),
        ).thenAnswer((_) async => const Success(1));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verifyNever(
          () => mockTaskGoalConnectorRepository.removeAllByTaskIds(any()),
        );
        verifyNever(
          () => mockTaskRepository.deleteByIdsWithSubtasks(any()),
        );
      });

      test('returns Failure when getting task IDs fails', () async {
        // Arrange
        final project = ProjectBuilder().withId('project-1').build();
        final dto = DeleteProjectDto(
          project: project,
          deletionMode: ProjectDeletionMode.deleteAll,
        );

        when(
          () => mockTaskRepository.getTaskIdsByProjectId(any()),
        ).thenAnswer((_) async => const Failure('error'));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockTaskGoalConnectorRepository.removeAllByTaskIds(any()),
        );
        verifyNever(
          () => mockTaskRepository.deleteByIdsWithSubtasks(any()),
        );
      });
    });

    group('when deletionMode is moveToPersonal', () {
      test('moves tasks to personal without connector cleanup', () async {
        // Arrange
        final project = ProjectBuilder().withId('project-1').build();
        final dto = DeleteProjectDto(
          project: project,
        );

        when(
          () => mockTaskRepository.clearProjectIdForProject(any()),
        ).thenAnswer((_) async => const Success(2));
        when(
          () => mockProjectRepository.delete(any()),
        ).thenAnswer((_) async => const Success(1));

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        verify(
          () => mockTaskRepository.clearProjectIdForProject('project-1'),
        ).called(1);
        verifyNever(
          () => mockTaskRepository.getTaskIdsByProjectId(any()),
        );
        verifyNever(
          () => mockTaskGoalConnectorRepository.removeAllByTaskIds(any()),
        );
      });
    });
  });
}
