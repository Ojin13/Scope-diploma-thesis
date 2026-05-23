import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/services/item_generation_service.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope/features/shop/domain/repository/daily_shop_item_repository.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template_registry.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

const int dailyShopItemCount = 8;

// local hour when the shop rolls over, period runs 18:00 to 18:00
const int shopRefreshHour = 18;

// each tier rolled once per refresh, remaining slots stay common
const double _legendaryChance = 0.05;
const double _epicChance = 0.15;
const double _rareChance = 0.20;

@lazySingleton
class DailyShopService {
  DailyShopService(
    this._dailyShopItemRepository,
    this._itemGenerationService,
    this._userRepository,
  );

  final DailyShopItemRepository _dailyShopItemRepository;
  final ItemGenerationService _itemGenerationService;
  final UserRepository _userRepository;

  Result<Stream<List<DailyShopItem>>> get shopItemsStream =>
      _dailyShopItemRepository.getStream();

  // idempotent, skips if today's items already exist
  Future<Result<void>> ensureTodaysShopExists() async {
    try {
      final snapshotResult = await _dailyShopItemRepository.getSnapshot();
      switch (snapshotResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to get daily shop snapshot',
            message,
          );
          return Failure(message);
        case Success(:final value):
          final nonDeletedItems = value
              .where((item) => !item.isDeleted)
              .toList();

          final periodStart = _currentShopPeriodStart();
          if (nonDeletedItems.isNotEmpty &&
              !nonDeletedItems.first.createdAt.isBefore(periodStart)) {
            return const Success(null);
          }

          for (final oldItem in nonDeletedItems) {
            await _dailyShopItemRepository.delete(oldItem.id);
          }

          return _generateTodaysItems();
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to ensure daily shop exists';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // gold cost is handled by the reroll use-case
  Future<Result<void>> regenerateShopItems() async {
    try {
      final snapshotResult = await _dailyShopItemRepository.getSnapshot();
      switch (snapshotResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to get snapshot for shop reroll',
            message,
          );
          return Failure(message);
        case Success(:final value):
          final nonDeletedItems = value
              .where((item) => !item.isDeleted)
              .toList();

          for (final item in nonDeletedItems) {
            await _dailyShopItemRepository.delete(item.id);
          }

          return _generateTodaysItems();
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to regenerate shop items';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<Result<int>> onItemPurchased(String shopItemId) {
    return _dailyShopItemRepository.delete(shopItemId);
  }

  Future<Result<void>> _generateTodaysItems({Random? random}) async {
    final rng = random ?? Random();
    try {
      final userResult = await _userRepository.getCurrentUser();
      int avatarLevel;
      switch (userResult) {
        case Failure(:final message):
          LoggerService.logWarning(
            'Failed to get user for shop generation, defaulting to level 1: '
            '$message',
          );
          avatarLevel = 1;
        case Success(:final value):
          if (value == null) {
            LoggerService.logWarning(
              'No current user found for shop generation, '
              'defaulting to level 1',
            );
            avatarLevel = 1;
          } else {
            avatarLevel = AvatarStatsService.calculateLevel(value);
          }
      }

      // unique templates, take first 8 after shuffle
      final templates = List.of(ItemTemplateRegistry.all)..shuffle(rng);
      final selectedTemplates = templates.take(dailyShopItemCount).toList();

      final rarities = List.filled(dailyShopItemCount, ItemRarity.common);
      final availableSlots = List.generate(dailyShopItemCount, (i) => i)
        ..shuffle(rng);

      var slotIndex = 0;
      if (rng.nextDouble() < _legendaryChance &&
          slotIndex < availableSlots.length) {
        rarities[availableSlots[slotIndex]] = ItemRarity.legendary;
        slotIndex++;
      }
      if (rng.nextDouble() < _epicChance && slotIndex < availableSlots.length) {
        rarities[availableSlots[slotIndex]] = ItemRarity.epic;
        slotIndex++;
      }

      if (rng.nextDouble() < _rareChance && slotIndex < availableSlots.length) {
        rarities[availableSlots[slotIndex]] = ItemRarity.rare;
        slotIndex++;
      }

      for (var i = 0; i < selectedTemplates.length; i++) {
        final template = selectedTemplates[i];
        final rarity = rarities[i];

        final itemInstance = _itemGenerationService.generate(
          template: template,
          level: avatarLevel,
          rarity: rarity,
        );

        final shopItem = DailyShopItem(
          id: createUuid(),
          name: itemInstance.name,
          description: itemInstance.description,
          imagePath: itemInstance.imagePath,
          itemType: itemInstance.itemType,
          itemLevel: itemInstance.itemLevel,
          rarity: itemInstance.rarity,
          baseStats: itemInstance.baseStats,
          bonusStats: itemInstance.bonusStats,
          buyPrice: itemInstance.buyPrice,
          templateId: template.templateId,
          isDeleted: false,
        );

        final createResult = await _dailyShopItemRepository.create(shopItem);
        if (createResult is Failure) {
          LoggerService.logError(
            'Failed to create shop item "${template.name}"',
            (createResult as Failure).message,
          );
        }
      }

      LoggerService.logDebug(
        'Generated $dailyShopItemCount daily shop items at level $avatarLevel',
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to generate daily shop items';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  static DateTime _currentShopPeriodStart() {
    final now = MockableDate.localNow();
    final todayRefresh = now.getStartOfDay().add(
      const Duration(hours: shopRefreshHour),
    );
    if (now.isBefore(todayRefresh)) {
      return todayRefresh.previousDay();
    }
    return todayRefresh;
  }
}
