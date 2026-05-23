import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_projection_source_factory.dart';
import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_projection_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_projection_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: HabitCompletionProjectionRepository)
class HabitCompletionProjectionRepositoryImpl
    extends
        MultiSourceRepository<
          HabitCompletionProjection,
          HabitCompletionProjectionsTableData
        >
    implements HabitCompletionProjectionRepository {
  HabitCompletionProjectionRepositoryImpl(
    HabitCompletionProjectionDao habitCompletionProjectionDao,
    this.habitUnitRepo,
  ) : super(
        localDbDataSource: HabitCompletionProjectionSourceFactory.createSource(
          habitCompletionProjectionDao,
        ),
      );
  final HabitUnitRepository habitUnitRepo;

  @override
  Result<Stream<List<HabitCompletionProjection>>> getHydratedStream() {
    try {
      final originalProjectionStream = getStream().getValue();
      final unitStream = habitUnitRepo.getStream().getValue();

      if ([
        originalProjectionStream,
        unitStream,
      ].any((stream) => stream == null)) {
        const msg =
            'Failed to fetch all necessary streams for habit completion projection hydration';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final hydratedProjectionStream =
          CombineLatestStream.combine2<
            List<HabitCompletionProjection>,
            List<HabitUnit>,
            List<HabitCompletionProjection>
          >(originalProjectionStream!, unitStream!, (projections, habitUnits) {
            // Create lookup map for efficient hydration
            final unitMap = <String, HabitUnit>{};
            for (final unit in habitUnits) {
              unitMap[unit.id] = unit;
            }

            return projections.map((projection) {
              var hydratedProjection = projection;

              // Hydrate habit unit
              final habitUnit = unitMap[projection.habitUnit.id];
              if (habitUnit != null) {
                hydratedProjection = hydratedProjection.copyWith(
                  habitUnit: habitUnit,
                );
              }

              return hydratedProjection;
            }).toList();
          });

      return Success(hydratedProjectionStream);
    } on Exception catch (e, stackTrace) {
      const msg =
          'Failed to fetch hydrated stream of habit completion projections';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Result<Stream<List<HabitCompletionProjection>>>
  getProjectionsByPremadeHabitId(String premadeHabitId) {
    try {
      final hydratedStreamResult = getHydratedStream();

      if (hydratedStreamResult is Failure) {
        return hydratedStreamResult;
      }

      final hydratedStream = hydratedStreamResult.getValue()!;

      final filteredStream = hydratedStream.map((projections) {
        return projections
            .where((projection) => projection.premadeHabitId == premadeHabitId)
            .toList();
      });

      return Success(filteredStream);
    } on Exception catch (e, stackTrace) {
      final msg =
          'Failed to fetch projections for premade habit ID: $premadeHabitId';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }
}
