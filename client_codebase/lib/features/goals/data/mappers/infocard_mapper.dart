import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/infocard_dto.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/services/current_user_service.dart';

// content comes from premade templates so nothing here is user-generated
class InfocardMapper {
  static Future<Infocard> toDomain(
    InfocardsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<InfocardsTableData> toEntity(
    Infocard domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static Infocard fromDto(InfocardDto dto) {
    return Infocard(
      id: dto.id,
      name: dto.name,
      content: dto.content,
      isRead: dto.isRead,
      goalId: dto.goalId,
      timePeriod: TimePeriod.empty(dto.timePeriodId),
      imagePath: dto.imagePath,
      sortOrder: dto.sortOrder,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static InfocardDto toDto(Infocard domain) {
    return InfocardDto(
      id: domain.id,
      name: domain.name,
      content: domain.content,
      isRead: domain.isRead,
      goalId: domain.goalId,
      timePeriodId: domain.timePeriod.id,
      imagePath: domain.imagePath,
      sortOrder: domain.sortOrder,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension InfocardsTableDataX on InfocardsTableData {
  Infocard toDomain() {
    return Infocard(
      id: id,
      name: name,
      content: content,
      isRead: isRead,
      goalId: goalId,
      timePeriod: TimePeriod.empty(timePeriodId),
      imagePath: imagePath,
      sortOrder: sortOrder,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension InfocardX on Infocard {
  InfocardsTableData toEntity({bool needsSync = true}) {
    return InfocardsTableData(
      id: id,
      name: name,
      content: content,
      isRead: isRead,
      goalId: goalId,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      timePeriodId: timePeriod.id,
      imagePath: imagePath,
      sortOrder: sortOrder,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
