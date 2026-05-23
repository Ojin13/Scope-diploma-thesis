import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/data/mappers/custom_premade_habit_mapper.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/repository/in_memory_custom_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/services/habit_projection_calculation_service.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_projections_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/services/unit_converter_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'premade_habit_detail_bloc.freezed.dart';
part 'premade_habit_detail_bloc_event.dart';
part 'premade_habit_detail_bloc_state.dart';

@injectable
class PremadeHabitDetailBloc
    extends Bloc<PremadeHabitDetailBlocEvent, PremadeHabitDetailBlocState> {
  PremadeHabitDetailBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
    required InMemoryCustomHabitRepository inMemoryCustomHabitRepository,
    required UserRepository userRepository,
    required PremadeHabitRepository premadeHabitRepository,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       _inMemoryCustomHabitRepository = inMemoryCustomHabitRepository,
       _userRepository = userRepository,
       _premadeHabitRepository = premadeHabitRepository,
       super(const PremadeHabitDetailBlocState()) {
    on<PremadeHabitDetailBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;
  final InMemoryCustomHabitRepository _inMemoryCustomHabitRepository;
  final UserRepository _userRepository;
  final PremadeHabitRepository _premadeHabitRepository;

  Future<void> _onEvent(
    PremadeHabitDetailBlocEvent event,
    Emitter<PremadeHabitDetailBlocState> emit,
  ) async {
    await event.map(
      loadPremadeHabit: (e) => _onLoadPremadeHabit(e, emit),
      deleteHabit: (e) => _onDeleteHabit(e, emit),
      resetHabit: (e) => _onResetHabit(e, emit),
      unlinkPremadeHabit: (e) => _onUnlinkPremadeHabit(e, emit),
      goalSettingsUpdate: (e) => _onGoalSettingsUpdate(e, emit),
      createHabitFromCache: (e) => _onCreateHabitFromCache(e, emit),
    );
  }

  Future<void> _onGoalSettingsUpdate(
    _GoalSettingsUpdateEvent event,
    Emitter<PremadeHabitDetailBlocState> emit,
  ) async {
    // Calculate all projections using the service. The values are in the
    // user's currently-selected unit (whatever the form's amount represents).
    final projections =
        HabitProjectionCalculationService.calculateAllProjections(
          goalValue: event.dto.goalValue,
          intervalType: event.dto.perIntervalType,
          showHabitIntervalType: event.dto.showHabitIntervalType,
          selectedDays: event.dto.selectedDays,
        );

    // Seeded projection rows always use the premade habit's original unit.
    // To match against them correctly, convert the user's per-period values
    // from their selected unit back to the seeded unit. Falls back to the raw
    // value when units are missing or unconvertible.
    final seededUnit = state.premadeHabit?.habitUnit;
    final selectedUnit = event.dto.selectedUnit;

    double toSeededUnit(double value) =>
        _convertBetweenUnits(value, from: selectedUnit, to: seededUnit) ??
        value;

    // Find nearest projection descriptions for each time period
    final descriptionPerMonth =
        HabitProjectionCalculationService.findNearestProjectionDescription(
          targetValue: toSeededUnit(projections.perMonth),
          projections:
              state.projectionsByPeriod[ProjectionTimePeriod.month] ?? [],
        );

    final descriptionPerSixMonths =
        HabitProjectionCalculationService.findNearestProjectionDescription(
          targetValue: toSeededUnit(projections.perSixMonths),
          projections:
              state.projectionsByPeriod[ProjectionTimePeriod.sixMonths] ?? [],
        );

    final descriptionPerYear =
        HabitProjectionCalculationService.findNearestProjectionDescription(
          targetValue: toSeededUnit(projections.perYear),
          projections:
              state.projectionsByPeriod[ProjectionTimePeriod.year] ?? [],
        );

    final descriptionPerFiveYears =
        HabitProjectionCalculationService.findNearestProjectionDescription(
          targetValue: toSeededUnit(projections.perFiveYears),
          projections:
              state.projectionsByPeriod[ProjectionTimePeriod.fiveYears] ?? [],
        );

    final descriptionPerTenYears =
        HabitProjectionCalculationService.findNearestProjectionDescription(
          targetValue: toSeededUnit(projections.perTenYears),
          projections:
              state.projectionsByPeriod[ProjectionTimePeriod.tenYears] ?? [],
        );

    // Update state with calculated projection values and descriptions
    emit(
      state.copyWith(
        projectedNumberOfCompletionsPerMonth: projections.perMonth,
        projectedNumberOfCompletionsPerSixMonths: projections.perSixMonths,
        projectedNumberOfCompletionsPerYear: projections.perYear,
        projectedNumberOfCompletionsPerFiveYears: projections.perFiveYears,
        projectedNumberOfCompletionsPerTenYears: projections.perTenYears,
        projectionDescriptionPerMonth: descriptionPerMonth,
        projectionDescriptionPerSixMonths: descriptionPerSixMonths,
        projectionDescriptionPerYear: descriptionPerYear,
        projectionDescriptionPerFiveYears: descriptionPerFiveYears,
        projectionDescriptionPerTenYears: descriptionPerTenYears,
      ),
    );
  }

  // returns null when the units don't share a convertible type, caller falls back to raw
  double? _convertBetweenUnits(
    double value, {
    required HabitUnit? from,
    required HabitUnit? to,
  }) {
    if (from == null || to == null) {
      return null;
    }
    if (from.id == to.id) {
      return value;
    }
    if (from.unitType != to.unitType) {
      return null;
    }
    switch (from.unitType) {
      case UnitType.weight:
        final fromUnit = UnitService.getWeightUnitById(from.id);
        final toUnit = UnitService.getWeightUnitById(to.id);
        if (fromUnit == null || toUnit == null) return null;
        return UnitService.convertWeight(
          value: value,
          from: fromUnit,
          to: toUnit,
        );
      case UnitType.time:
        final fromUnit = UnitService.getTimeUnitById(from.id);
        final toUnit = UnitService.getTimeUnitById(to.id);
        if (fromUnit == null || toUnit == null) return null;
        return UnitService.convertTime(
          value: value,
          from: fromUnit,
          to: toUnit,
        );
      case UnitType.length:
        final fromUnit = UnitService.getLengthUnitById(from.id);
        final toUnit = UnitService.getLengthUnitById(to.id);
        if (fromUnit == null || toUnit == null) return null;
        return UnitService.convertLength(
          value: value,
          from: fromUnit,
          to: toUnit,
        );
      case UnitType.volume:
        final fromUnit = UnitService.getVolumeUnitById(from.id);
        final toUnit = UnitService.getVolumeUnitById(to.id);
        if (fromUnit == null || toUnit == null) return null;
        return UnitService.convertVolume(
          value: value,
          from: fromUnit,
          to: toUnit,
        );
      case UnitType.custom:
      case UnitType.times:
        return null;
    }
  }

  Future<void> _onLoadPremadeHabit(
    _LoadPremadeHabitEvent event,
    Emitter<PremadeHabitDetailBlocState> emit,
  ) async {
    emit(state.copyWith(status: PremadeHabitDetailBlocStatus.loading));

    // Get premade habits stream - if from cache, create a stream with cached habit
    Stream<List<PremadeHabit>> premadeHabitsStream;
    if (event.isFromCache) {
      // Get habit from cache and convert to domain model
      final cachedHabitDto = _inMemoryCustomHabitRepository.getHabitById(
        event.premadeHabitId,
      );

      if (cachedHabitDto == null) {
        LoggerService.logError(
          'Custom premade habit with id ${event.premadeHabitId} '
          'not found in cache',
        );
        emit(
          state.copyWith(
            status: PremadeHabitDetailBlocStatus.error,
            errorMessage: 'Custom premade habit not found in cache',
          ),
        );
        return;
      }

      // Convert cached DTO to domain model (unit and interval are already included in DTO)
      // Category and author need to be hydrated separately
      final premadeHabit = CustomPremadeHabitMapper.toDomain(cachedHabitDto);
      premadeHabitsStream = Stream.value([premadeHabit]);
    } else {
      // Get from database stream
      final premadeHabitsResult = await _habitFacade.getPremadeHabitsUseCase(
        NoParams(),
      );
      premadeHabitsStream = premadeHabitsResult.getOrDefault(
        Stream<List<PremadeHabit>>.value([]),
      );
    }

    // Get all habits stream
    final allHabitsResult = await _habitFacade.getAllHabitsUseCase(NoParams());
    final allHabitsStream = allHabitsResult.getOrDefault(
      Stream<List<Habit>>.value([]),
    );

    // Get projections stream for this premade habit
    final projectionsResult = await _habitFacade
        .getProjectionsByPremadeHabitIdUseCase(event.premadeHabitId);
    final projectionsStream = projectionsResult.getOrDefault(
      Stream<List<HabitCompletionProjection>>.value([]),
    );

    // Get user cache stream for hydrating author when loading from cache
    final userCacheStream = _userRepository.userCache;

    // Capture isFromCache for use in combine function
    final isFromCache = event.isFromCache;

    // Combine streams to reactively update when any changes
    // Note: When loading from database, premadeHabitsStream is already hydrated
    // (authors, units, intervals) from PremadeHabitRepository.getHydratedStream()
    // Categories are now an enum (HabitCategoryType) and don't need hydration.
    // When loading from cache, we only need to hydrate the author manually.
    final combinedStream =
        CombineLatestStream.combine4<
          List<PremadeHabit>,
          List<Habit>,
          List<HabitCompletionProjection>,
          Map<String, AppUser>,
          ({
            PremadeHabit? premadeHabit,
            Habit? existingHabit,
            Map<ProjectionTimePeriod, List<HabitCompletionProjection>>
            projectionsByPeriod,
          })
        >(
          premadeHabitsStream,
          allHabitsStream,
          projectionsStream,
          userCacheStream,
          (premadeHabits, allHabits, projections, userCache) {
            // Find the premade habit by ID
            var premadeHabit = premadeHabits.cast<PremadeHabit?>().firstWhere(
              (habit) => habit?.id == event.premadeHabitId,
              orElse: () => null,
            );

            // If loading from cache, hydrate the author
            if (isFromCache && premadeHabit != null) {
              if (premadeHabit.author != null) {
                final author = userCache[premadeHabit.author!.id];
                if (author != null) {
                  premadeHabit = premadeHabit.copyWith(author: author);
                } else if (!_userRepository.isFetchingUser(
                  premadeHabit.author!.id,
                )) {
                  // Trigger fetch for author user (fire and forget)
                  _userRepository.fetchUserById(premadeHabit.author!.id);
                }
              }
            }

            // Find existing habit with matching premadeHabitId
            final existingHabit = allHabits.cast<Habit?>().firstWhere(
              (habit) => habit?.premadeHabitId == event.premadeHabitId,
              orElse: () => null,
            );

            // Organize projections by time period
            final projectionsByPeriod =
                <ProjectionTimePeriod, List<HabitCompletionProjection>>{};
            for (final projection in projections) {
              if (!projectionsByPeriod.containsKey(projection.timePeriod)) {
                projectionsByPeriod[projection.timePeriod] = [];
              }
              projectionsByPeriod[projection.timePeriod]!.add(projection);
            }

            // Sort variants within each period (weak, ideal, overkill)
            for (final entry in projectionsByPeriod.entries) {
              entry.value.sort((a, b) {
                final variantOrder = {
                  ProjectionVariant.weak: 0,
                  ProjectionVariant.ideal: 1,
                  ProjectionVariant.overkill: 2,
                };
                return variantOrder[a.variant]!.compareTo(
                  variantOrder[b.variant]!,
                );
              });
            }

            return (
              premadeHabit: premadeHabit,
              existingHabit: existingHabit,
              projectionsByPeriod: projectionsByPeriod,
            );
          },
        );

    // Watch the combined stream and emit states reactively
    await emit.forEach(
      combinedStream,
      onData: (data) {
        if (data.premadeHabit == null) {
          // Dedupe stream-mapper log: only log on first transition into error.
          if (state.status != PremadeHabitDetailBlocStatus.error) {
            LoggerService.logError(
              'Premade habit with id ${event.premadeHabitId} not found',
            );
          }
          return state.copyWith(
            status: PremadeHabitDetailBlocStatus.error,
            errorMessage: 'Premade habit not found',
          );
        }

        return state.copyWith(
          status: PremadeHabitDetailBlocStatus.loaded,
          premadeHabit: data.premadeHabit,
          existingHabit: data.existingHabit,
          projectionsByPeriod: data.projectionsByPeriod,
        );
      },
    );
  }

  Future<void> _onDeleteHabit(
    _DeleteHabitEvent event,
    Emitter<PremadeHabitDetailBlocState> emit,
  ) async {
    final result = await _habitFacade.deleteHabitUseCase(event.habit);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit deleted successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete habit.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(PremadeHabitDetailBlocEvent.deleteHabit(event.habit));
          },
        );
    }
  }

  Future<void> _onResetHabit(
    _ResetHabitEvent event,
    Emitter<PremadeHabitDetailBlocState> emit,
  ) async {
    final result = await _habitFacade.resetHabitUseCase(event.habit);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit reset successfully. Starting fresh!',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to reset habit.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(PremadeHabitDetailBlocEvent.resetHabit(event.habit));
          },
        );
    }
  }

  Future<void> _onUnlinkPremadeHabit(
    _UnlinkPremadeHabitEvent event,
    Emitter<PremadeHabitDetailBlocState> emit,
  ) async {
    final result = await _habitFacade.unlinkPremadeHabitUseCase(event.habit);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit unlinked successfully. You can now fully edit it.',
          type: SnackBarType.success,
        );
        // Signal the UI to navigate away - the premade habit was deleted
        // locally by the unlink use case, so reloading would cause a
        // "not found" error.
        emit(state.copyWith(unlinkedHabitId: event.habit.id));
      case Failure(:final message):
        _snackBarService.showSnackBar(
          message: message.isNotEmpty ? message : 'Failed to unlink habit.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(PremadeHabitDetailBlocEvent.unlinkPremadeHabit(event.habit));
          },
        );
    }
  }

  // pulls the cached DTO, prepares local premade plus unit clone, then creates the habit
  Future<void> _onCreateHabitFromCache(
    _CreateHabitFromCacheEvent event,
    Emitter<PremadeHabitDetailBlocState> emit,
  ) async {
    final dto = event.dto;

    // 1. Get the cached DTO from the in-memory repository
    final cachedHabitDto = _inMemoryCustomHabitRepository.getHabitById(
      dto.premadeHabitId,
    );

    if (cachedHabitDto == null) {
      LoggerService.logError(
        'Cannot create habit: cached premade habit with id '
        '${dto.premadeHabitId} not found',
      );
      _snackBarService.showSnackBar(
        message: 'Failed to create habit: premade habit not found',
        type: SnackBarType.error,
      );
      return;
    }

    // 2. Prepare the cached data (save premade habit, interval, create unit clone)
    final prepareResult = await _habitFacade.prepareCachedPremadeHabitUseCase(
      cachedHabitDto,
    );

    switch (prepareResult) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to create habit',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(PremadeHabitDetailBlocEvent.createHabitFromCache(dto));
          },
        );
        return;

      case Success(:final value):
        // 3. Fetch the premade habit from local DB to get stat values
        int? statStrength;
        int? statIntelligence;
        int? statSocial;
        int? statVitality;
        int? statClarity;

        final premadeHabitResult = await _premadeHabitRepository.getById(
          value.premadeHabitId,
        );
        switch (premadeHabitResult) {
          case Success(:final value):
            final premadeHabit = value;
            statStrength = premadeHabit.statStrength;
            statIntelligence = premadeHabit.statIntelligence;
            statSocial = premadeHabit.statSocial;
            statVitality = premadeHabit.statVitality;
            statClarity = premadeHabit.statClarity;
          case Failure():
            // If we can't fetch the premade habit, continue without stats
            break;
        }

        // 4. Create the habit with the local unit and stat values
        final creationDto = HabitCreationDto(
          name: dto.name,
          description: dto.description,
          isBadHabit: dto.isBadHabit,
          goalIntervalType: dto.goalIntervalType,
          showHabitIntervalType: dto.showHabitIntervalType,
          showHabitOnDays: dto.showHabitOnDays,
          completionGoal: dto.completionGoal,
          habitUnitChoice: ExistingHabitUnit(value.localUnit),
          goalUnitChoice: ExistingHabitUnit(value.localUnit),
          iconCode: dto.iconCode,
          premadeHabitId: value.premadeHabitId,
          startDate: dto.startDate,
          endDate: dto.endDate,
          category: dto.categoryType,
          statStrength: statStrength,
          statIntelligence: statIntelligence,
          statSocial: statSocial,
          statVitality: statVitality,
          statClarity: statClarity,
          linkToGoalId: dto.linkToGoalId,
          reminderMinuteOfDay: dto.reminderMinuteOfDay,
        );

        final createResult = await _habitFacade.createHabitUseCase(creationDto);

        switch (createResult) {
          case Success(:final value):
            emit(state.copyWith(createdHabitId: value));
            _snackBarService.showSnackBar(
              message: 'Habit created successfully',
              type: SnackBarType.success,
            );
          case Failure():
            _snackBarService.showSnackBar(
              message: 'Failed to create habit',
              type: SnackBarType.error,
              tryAgainCallback: () {
                if (isClosed) return;
                add(PremadeHabitDetailBlocEvent.createHabitFromCache(dto));
              },
            );
        }
    }
  }
}
