import 'dart:async';

import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/services/achievement_check_service.dart';
import 'package:scope/features/achievements/presentation/widgets/achievement_unlock_dialog.dart';

abstract class AchievementTriggerHelper {
  static Future<void> fire(
    AchievementCheckService service,
    AchievementTrigger trigger,
  ) async {
    final unlockedDefinitions = await service.checkAchievements(trigger);

    for (final definition in unlockedDefinitions) {
      unawaited(
        ModalService.showModal<void>(
          modal: AchievementUnlockDialog(definition: definition),
        ),
      );
    }
  }
}
