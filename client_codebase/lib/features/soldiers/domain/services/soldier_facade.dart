import 'package:injectable/injectable.dart';

import 'package:scope/features/soldiers/domain/usecases/crud/apply_stats_usecase.dart';
import 'package:scope/features/soldiers/domain/usecases/crud/update_soldier_usecase.dart';

@injectable
class SoldierFacade {
  SoldierFacade(this.updateSoldierUseCase, this.applyStatsUseCase);
  final UpdateSoldierUseCase updateSoldierUseCase;
  final ApplyStatsUseCase applyStatsUseCase;
}
