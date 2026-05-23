import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/achievements/data/static_data/achievement_definitions_data.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope/features/achievements/domain/repository/achievement_definition_repository.dart';
import 'package:scope/features/achievements/domain/repository/user_achievement_repository.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: AchievementDefinitionRepository)
class AchievementDefinitionRepositoryImpl
    implements AchievementDefinitionRepository {
  AchievementDefinitionRepositoryImpl(
    this._userAchievementRepository,
    this._remoteDbDataSource,
  );

  final UserAchievementRepository _userAchievementRepository;
  final RemoteDbDataSource _remoteDbDataSource;

  Map<String, double>? _unlockPercentagesCache;
  DateTime? _unlockPercentagesCacheTime;
  static const _cacheDuration = Duration(minutes: 15);

  @override
  Result<Stream<List<AchievementDefinition>>> getStream() {
    try {
      return Success(
        Stream.value(AchievementDefinitionsData.all),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get achievement definitions stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Result<Stream<List<AchievementDefinition>>> getHydratedStream() {
    try {
      final definitionsResult = getStream();
      final definitionsStream = definitionsResult.getValue();
      if (definitionsStream == null) {
        return const Failure('Failed to get achievement definitions stream');
      }

      final userAchievementsResult = _userAchievementRepository.getStream();
      final userAchievementsStream = userAchievementsResult.getValue();
      if (userAchievementsStream == null) {
        return const Failure('Failed to get user achievements stream');
      }

      final hydratedStream =
          CombineLatestStream.combine2<
            List<AchievementDefinition>,
            List<UserAchievement>,
            List<AchievementDefinition>
          >(
            definitionsStream,
            userAchievementsStream,
            _hydrateDefinitions,
          );

      return Success(hydratedStream);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to get hydrated achievement definitions stream',
        e,
        stackTrace,
      );
      return const Failure(
        'Failed to get hydrated achievement definitions stream',
      );
    }
  }

  @override
  Future<Result<Map<String, double>>> getUnlockPercentages() async {
    try {
      if (_unlockPercentagesCache != null &&
          _unlockPercentagesCacheTime != null) {
        final elapsed = MockableDate.utcNow().difference(
          _unlockPercentagesCacheTime!,
        );
        if (elapsed < _cacheDuration) {
          return Success(_unlockPercentagesCache!);
        }
      }

      final result = await _remoteDbDataSource
          .getAchievementUnlockPercentages();
      switch (result) {
        case Success(:final value):
          _unlockPercentagesCache = value;
          _unlockPercentagesCacheTime = MockableDate.utcNow();
          return Success(value);
        case Failure(:final message):
          // stale cache beats nothing
          if (_unlockPercentagesCache != null) {
            return Success(_unlockPercentagesCache!);
          }
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch achievement unlock percentages';
      LoggerService.logError(msg, e, stackTrace);
      if (_unlockPercentagesCache != null) {
        return Success(_unlockPercentagesCache!);
      }
      return const Failure(msg);
    }
  }

  @override
  Future<Result<List<AchievementDefinition>>> getSnapshot() async {
    return Success(AchievementDefinitionsData.all);
  }

  @override
  Result<Stream<AchievementDefinition?>> getStreamById(String id) {
    try {
      final definition = AchievementDefinitionsData.all.where(
        (d) => d.id == id,
      );
      if (definition.isEmpty) {
        return Failure('Achievement definition not found: $id');
      }
      return Success(Stream.value(definition.first));
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get achievement definition stream by id';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<AchievementDefinition>> getById(String id) async {
    final definition = AchievementDefinitionsData.all.where(
      (d) => d.id == id,
    );
    if (definition.isEmpty) {
      return Failure('Achievement definition not found: $id');
    }
    return Success(definition.first);
  }

  @override
  Future<Result<AchievementDefinition>> getByIdIncludingDeleted(
    String id,
  ) async {
    return getById(id);
  }

  @override
  Future<Result<AchievementDefinition>> create(AchievementDefinition item) {
    return Future.value(
      const Failure('Achievement definitions are static and cannot be created'),
    );
  }

  @override
  Future<Result<AchievementDefinition>> update(AchievementDefinition item) {
    return Future.value(
      const Failure('Achievement definitions are static and cannot be updated'),
    );
  }

  @override
  Future<Result<AchievementDefinition>> updateWithNulls(
    AchievementDefinition item,
  ) {
    return Future.value(
      const Failure('Achievement definitions are static and cannot be updated'),
    );
  }

  @override
  Future<Result<int>> delete(String id, {String? operationId}) {
    return Future.value(
      const Failure('Achievement definitions are static and cannot be deleted'),
    );
  }

  @override
  Future<Result<AchievementDefinition>> restore(String id) {
    return Future.value(
      const Failure(
        'Achievement definitions are static and cannot be restored',
      ),
    );
  }

  @override
  Future<Result<String?>> getOperationId(String id) {
    return Future.value(const Success(null));
  }

  @override
  Future<Result<bool>> checkNeedsSync(String id) {
    return Future.value(const Success(false));
  }

  List<AchievementDefinition> _hydrateDefinitions(
    List<AchievementDefinition> definitions,
    List<UserAchievement> userAchievements,
  ) {
    final unlockDates = <String, DateTime>{
      for (final achievement in userAchievements)
        achievement.achievementDefinitionId: achievement.achievedAt,
    };

    return definitions.map((definition) {
      final unlockedAt = unlockDates[definition.id];

      return definition.copyWith(
        isUnlocked: unlockedAt != null,
        unlockedAt: unlockedAt,
      );
    }).toList();
  }
}
