import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/repository/in_memory_custom_habit_repository.dart';
import 'package:scope/features/habits/domain/usecases/dto/get_custom_premade_habits_params.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetCustomPremadeHabitsUseCase
    implements
        UseCase<List<CustomPremadeHabitDto>, GetCustomPremadeHabitsParams> {
  GetCustomPremadeHabitsUseCase(this._remoteDbDataSource, this._cache);
  final RemoteDbDataSource _remoteDbDataSource;
  final InMemoryCustomHabitRepository _cache;

  @override
  Future<Result<List<CustomPremadeHabitDto>>> call(
    GetCustomPremadeHabitsParams params,
  ) async {
    try {
      // Clear cache if force refresh is requested
      if (params.forceRefresh) {
        _cache.clear();
        LoggerService.logDebug('Cache cleared for forced refresh');
      }

      // Check if cache is valid
      if (_cache.isCacheValid && !_cache.isEmpty) {
        LoggerService.logDebug('Returning cached custom premade habits');
        return Success(_cache.habits.values.toList());
      }

      // Fetch from API
      final result = await _remoteDbDataSource.getAllCustomPremadeHabits();

      switch (result) {
        case Success(value: final response):
          // Update cache
          _cache.updateCache(response.habits);
          LoggerService.logDebug(
            'Fetched ${response.habits.length} custom premade habits from API',
          );
          return Success(response.habits);

        case Failure(:final message):
          LoggerService.logWarning('Failed to fetch custom habits: $message');
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch custom premade habits';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }
}
