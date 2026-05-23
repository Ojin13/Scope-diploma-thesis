import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_infocard_source_factory.dart';
import 'package:scope/features/goals/domain/models/premade_infocard.dart';
import 'package:scope/features/goals/domain/repository/premade_infocard_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_infocard_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: PremadeInfocardRepository)
class PremadeInfocardRepositoryImpl
    extends MultiSourceRepository<PremadeInfocard, PremadeInfocardsTableData>
    implements PremadeInfocardRepository {
  PremadeInfocardRepositoryImpl(
    PremadeInfocardDao premadeInfocardDao,
  ) : super(
        localDbDataSource: PremadeInfocardSourceFactory.createSource(
          premadeInfocardDao,
        ),
      );

  @override
  Result<Stream<Map<String, List<PremadeInfocard>>>>
  getHydratedStreamByGoalId() {
    try {
      final infocardStream = getStream().getValue();

      if (infocardStream == null) {
        return const Failure(
          'Failed to fetch premade infocard stream for hydration',
        );
      }

      final hydratedStream = infocardStream.map(_buildInfocardsByGoalId);
      return Success(hydratedStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create hydrated premade infocard stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Map<String, List<PremadeInfocard>> _buildInfocardsByGoalId(
    List<PremadeInfocard> premadeInfocards,
  ) {
    final infocardsByGoalId = <String, List<PremadeInfocard>>{};

    for (final infocard in premadeInfocards) {
      if (infocard.isDeleted) continue;
      infocardsByGoalId
          .putIfAbsent(infocard.premadeGoalId, () => [])
          .add(infocard);
    }

    for (final infocards in infocardsByGoalId.values) {
      infocards.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    }

    return infocardsByGoalId;
  }
}
