import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/usecases/crud/update_project_usecase.dart';
import 'package:scope/features/projects/domain/usecases/dto/project_update_dto.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateProjectUsecase usecase;
  late MockProjectRepository mockProjectRepository;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockProjectRepository = MockProjectRepository();
    usecase = UpdateProjectUsecase(mockProjectRepository);
  });

  group('UpdateProjectUsecase', () {
    test('updates both name and description when provided', () async {
      // Arrange
      final project = ProjectBuilder()
          .withId('project-1')
          .withName('Original Name')
          .withDescription('Original Description')
          .build();
      final dto = ProjectUpdateDto(
        project: project,
        name: 'New Name',
        description: 'New Description',
      );

      when(() => mockProjectRepository.update(any())).thenAnswer(
        (_) async => Success(ProjectBuilder().build()),
      );

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Success<void>>());
      final captured = verify(
        () => mockProjectRepository.update(captureAny()),
      ).captured;
      final updatedProject = captured.first as Project;
      expect(updatedProject.id, 'project-1');
      expect(updatedProject.name, 'New Name');
      expect(updatedProject.description, 'New Description');
    });

    test('preserves original name when DTO name is null', () async {
      // Arrange
      final project = ProjectBuilder()
          .withId('project-1')
          .withName('Original Name')
          .withDescription('Original Description')
          .build();
      final dto = ProjectUpdateDto(
        project: project,
        description: 'New Description',
      );

      when(() => mockProjectRepository.update(any())).thenAnswer(
        (_) async => Success(ProjectBuilder().build()),
      );

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Success<void>>());
      final captured = verify(
        () => mockProjectRepository.update(captureAny()),
      ).captured;
      final updatedProject = captured.first as Project;
      expect(updatedProject.name, 'Original Name');
      expect(updatedProject.description, 'New Description');
    });

    test(
      'preserves original description when DTO description is null',
      () async {
        // Arrange
        final project = ProjectBuilder()
            .withId('project-1')
            .withName('Original Name')
            .withDescription('Original Description')
            .build();
        final dto = ProjectUpdateDto(
          project: project,
          name: 'New Name',
        );

        when(() => mockProjectRepository.update(any())).thenAnswer(
          (_) async => Success(ProjectBuilder().build()),
        );

        // Act
        final result = await usecase(dto);

        // Assert
        expect(result, isA<Success<void>>());
        final captured = verify(
          () => mockProjectRepository.update(captureAny()),
        ).captured;
        final updatedProject = captured.first as Project;
        expect(updatedProject.name, 'New Name');
        expect(updatedProject.description, 'Original Description');
      },
    );

    test('preserves all fields when no updates provided', () async {
      // Arrange
      final project = ProjectBuilder()
          .withId('project-1')
          .withName('Original Name')
          .withDescription('Original Description')
          .build();
      final dto = ProjectUpdateDto(project: project);

      when(() => mockProjectRepository.update(any())).thenAnswer(
        (_) async => Success(ProjectBuilder().build()),
      );

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Success<void>>());
      final captured = verify(
        () => mockProjectRepository.update(captureAny()),
      ).captured;
      final updatedProject = captured.first as Project;
      expect(updatedProject.name, 'Original Name');
      expect(updatedProject.description, 'Original Description');
    });

    test('returns failure when repository update fails', () async {
      // Arrange
      final project = ProjectBuilder().withId('project-1').build();
      final dto = ProjectUpdateDto(
        project: project,
        name: 'New Name',
      );

      when(
        () => mockProjectRepository.update(any()),
      ).thenAnswer((_) async => const Failure('Repository error'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'Failed to update project');
    });
  });
}
