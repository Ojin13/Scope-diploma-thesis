import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// max daily arena charges from a journal entry
const int maxDailyArenaCharges = 4;

// arena is online-only, backend is the single source of truth for charges
@injectable
class GetArenaChargesUseCase {
  GetArenaChargesUseCase(this._remoteDbDataSource);

  final RemoteDbDataSource _remoteDbDataSource;

  Future<Result<ArenaChargesResult>> call() async {
    final result = await _remoteDbDataSource.getArenaCharges();

    switch (result) {
      case Failure(:final message, :final errorCode):
        LoggerService.logWarning(
          'Failed to fetch arena charges: $errorCode',
        );
        return Failure(message, errorCode: errorCode);
      case Success(:final value):
        final charges = value.charges;
        final total = charges.free + charges.purchased;
        return Success(
          ArenaChargesResult(
            availableCharges: charges.available,
            totalCharges: total,
            hasJournalEntryToday: charges.hasJournalEntryToday,
            purchasedCharges: charges.purchased,
            freeChargesExhausted:
                charges.hasJournalEntryToday && charges.used >= charges.free,
          ),
        );
    }
  }
}

class ArenaChargesResult {
  ArenaChargesResult({
    required this.availableCharges,
    required this.totalCharges,
    required this.hasJournalEntryToday,
    required this.purchasedCharges,
    required this.freeChargesExhausted,
  });

  final int availableCharges;
  final int totalCharges;
  final bool hasJournalEntryToday;

  final int purchasedCharges;
  final bool freeChargesExhausted;
}
