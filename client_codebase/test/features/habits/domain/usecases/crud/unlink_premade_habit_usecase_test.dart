import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/crud/unlink_premade_habit_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UnlinkPremadeHabitUseCase usecase;
  late MockHabitRepository mockHabitRepository;
  late MockHabitIntervalRepository mockHabitIntervalRepository;
  late MockUserEventRepository mockUserEventRepository;
  late MockPremadeHabitRepository mockPremadeHabitRepository;
  late MockHabitUnitRepository mockHabitUnitRepository;
  late MockUnitOfWork mockUnitOfWork;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockHabitRepository = MockHabitRepository();
    mockHabitIntervalRepository = MockHabitIntervalRepository();
    mockUserEventRepository = MockUserEventRepository();
    mockPremadeHabitRepository = MockPremadeHabitRepository();
    mockHabitUnitRepository = MockHabitUnitRepository();
    mockUnitOfWork = MockUnitOfWork();
    usecase = UnlinkPremadeHabitUseCase(
      habitRepository: mockHabitRepository,
      habitIntervalRepository: mockHabitIntervalRepository,
      userEventRepository: mockUserEventRepository,
      premadeHabitRepository: mockPremadeHabitRepository,
      habitUnitRepository: mockHabitUnitRepository,
      unitOfWork: mockUnitOfWork,
    );
  });

  group('UnlinkPremadeHabitUseCase', () {
    group('when habit has no premadeHabitId', () {
      test('returns Failure', () async {
        // Arrange
        final habit = HabitBuilder().build();

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockPremadeHabitRepository.getById(any()));
      });
    });

    group('when premade habit has no author (default premade)', () {
      test('returns Failure', () async {
        // Arrange
        final habit = HabitBuilder().withPremadeHabitId('premade-1').build();
        final premadeHabit = PremadeHabitBuilder().withId('premade-1').build();

        when(
          () => mockPremadeHabitRepository.getById('premade-1'),
        ).thenAnswer((_) async => Success(premadeHabit));

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockHabitRepository.updateWithNulls(any()));
      });
    });

    group('when custom premade habit (has author)', () {
      test('returns Success and performs all unlink steps', () async {
        // Arrange
        final author = AppUserBuilder().build();
        final habitUnit = HabitUnitBuilder().clonedFromPremade().build();
        final habit = HabitBuilder()
            .withPremadeHabitId('premade-1')
            .withHabitUnit(habitUnit)
            .build();
        final premadeHabit = PremadeHabitBuilder()
            .withId('premade-1')
            .withAuthor(author)
            .build();

        when(
          () => mockPremadeHabitRepository.getById('premade-1'),
        ).thenAnswer((_) async => Success(premadeHabit));
        when(
          () => mockHabitRepository.updateWithNulls(any()),
        ).thenAnswer((_) async => Success(habit));
        when(
          () => mockHabitUnitRepository.update(any()),
        ).thenAnswer((_) async => Success(habitUnit));
        when(
          () => mockUserEventRepository.create(any()),
        ).thenAnswer((_) async => Success(FakeUserEvent()));
        when(
          () => mockPremadeHabitRepository.changeUsageCount(any(), any()),
        ).thenAnswer((_) async => Success(premadeHabit));
        when(
          () => mockPremadeHabitRepository.delete(any()),
        ).thenAnswer((_) async => const Success(0));
        when(
          () => mockHabitIntervalRepository.delete(any()),
        ).thenAnswer((_) async => const Success(0));
        when(
          () => mockHabitUnitRepository.delete(any()),
        ).thenAnswer((_) async => const Success(0));

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockHabitRepository.updateWithNulls(any())).called(1);
        verify(() => mockUserEventRepository.create(any())).called(1);
        verify(
          () => mockPremadeHabitRepository.changeUsageCount('premade-1', -1),
        ).called(1);
        verify(() => mockPremadeHabitRepository.delete('premade-1')).called(1);
      });
    });

    group('when getPremadeHabit fails', () {
      test('returns Failure', () async {
        // Arrange
        final habit = HabitBuilder().withPremadeHabitId('premade-1').build();

        when(
          () => mockPremadeHabitRepository.getById('premade-1'),
        ).thenAnswer((_) async => const Failure('not found'));

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Failure<void>>());
        verifyNever(() => mockHabitRepository.updateWithNulls(any()));
      });
    });

    group('error handling', () {
      test('returns Failure when unexpected exception occurs', () async {
        // Arrange
        final habit = HabitBuilder().withPremadeHabitId('premade-1').build();

        when(
          () => mockPremadeHabitRepository.getById('premade-1'),
        ).thenThrow(Exception('Unexpected'));

        // Act
        final result = await usecase(habit);

        // Assert
        expect(result, isA<Failure<void>>());
      });
    });
  });
}
