import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_source_factory.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_repository.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_required_habit_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: PremadeDungeonRepository)
class PremadeDungeonRepositoryImpl
    extends MultiSourceRepository<PremadeDungeon, PremadeDungeonsTableData>
    implements PremadeDungeonRepository {
  PremadeDungeonRepositoryImpl(
    PremadeDungeonDao premadeDungeonDao,
    this._requiredHabitDao,
  ) : super(
        localDbDataSource: PremadeDungeonSourceFactory.createSource(
          premadeDungeonDao,
        ),
      );

  final PremadeDungeonRequiredHabitDao _requiredHabitDao;

  @override
  Result<Stream<PremadeDungeon?>> watchHydratedById(String dungeonId) {
    try {
      final streamResult = getStream();

      switch (streamResult) {
        case Success(:final value):
          final combined = CombineLatestStream.combine2(
            value,
            _requiredHabitDao.watchByDungeonId(dungeonId),
            (List<PremadeDungeon> dungeons, requiredHabits) {
              final dungeon = dungeons
                  .where((d) => d.id == dungeonId && !d.isDeleted)
                  .firstOrNull;

              if (dungeon == null) return null;

              final habitIds = requiredHabits
                  .map((rh) => rh.premadeHabitId)
                  .toList();

              return dungeon.copyWith(requiredPremadeHabitIds: habitIds);
            },
          );
          return Success(combined);
        case Failure(:final message, :final errorCode):
          LoggerService.logError(
            'Failed to watch premade dungeon by id $dungeonId: $message',
          );
          return Failure(message, errorCode: errorCode);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to watch premade dungeon by id';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
