import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/services/encryption_service.dart';

// Stable idempotency keys for once-per-entity reward events.
// Repeatable events (habit completion, arena entry) pass null and fall back
// to the UserEvent UUID in UserEventQueuer.
class IdempotencyKeyBuilder {
  const IdempotencyKeyBuilder._();

  static String shopPurchase(String shopItemId) =>
      _hash(RewardReason.shopPurchase, shopItemId);

  static String questCompletion(String questId) =>
      _hash(RewardReason.questCompletion, questId);

  static String sellItem(String itemInstanceId) =>
      _hash(RewardReason.sellItem, itemInstanceId);

  static String checklistCompletion(String itemTypeName) =>
      _hash(RewardReason.checklistCompletion, itemTypeName);

  static String achievementCompletion(String achievementDefinitionId) =>
      _hash(RewardReason.achievementCompletion, achievementDefinitionId);

  // Sub-goal entity doesn't exist yet (lazy creation), so identity is the
  // parent + premade slot pair.
  static String earlySubGoalUnlock(
    String parentGoalId,
    String premadeSubGoalId,
  ) =>
      _hash(RewardReason.earlySubGoalUnlock, '$parentGoalId|$premadeSubGoalId');

  static String infocardCompletion(String infocardId) =>
      _hash(RewardReason.infocardCompletion, infocardId);

  static String wishlistPurchase(String wishlistItemId) =>
      _hash(RewardReason.wishlistPurchase, wishlistItemId);

  static String _hash(RewardReason reason, String entityId) {
    final fullHash = EncryptionService.sha256ofString(
      '${reason.name}|$entityId',
    );
    return fullHash.substring(0, 16);
  }
}
