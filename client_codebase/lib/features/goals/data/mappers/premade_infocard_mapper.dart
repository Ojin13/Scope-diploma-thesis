import 'package:scope/features/goals/domain/models/premade_infocard.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_infocard_dto.dart';

class PremadeInfocardMapper {
  static Future<PremadeInfocard> toDomain(
    PremadeInfocardsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeInfocardsTableData> toEntity(
    PremadeInfocard domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeInfocard fromDto(PremadeInfocardDto dto) {
    return PremadeInfocard(
      id: dto.id,
      name: dto.name,
      content: dto.content,
      premadeGoalId: dto.premadeGoalId,
      imagePath: dto.imagePath,

      sortOrder: dto.sortOrder,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static PremadeInfocardDto toDto(PremadeInfocard domain) {
    return PremadeInfocardDto(
      id: domain.id,
      name: domain.name,
      content: domain.content,
      premadeGoalId: domain.premadeGoalId,
      imagePath: domain.imagePath,

      sortOrder: domain.sortOrder,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension PremadeInfocardsTableDataX on PremadeInfocardsTableData {
  Future<PremadeInfocard> toDomain() async {
    return PremadeInfocard(
      id: id,
      name: name,
      content: content,
      premadeGoalId: premadeGoalId,
      imagePath: imagePath,

      sortOrder: sortOrder,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeInfocardX on PremadeInfocard {
  Future<PremadeInfocardsTableData> toEntity({
    bool needsSync = true,
  }) async {
    return PremadeInfocardsTableData(
      id: id,
      name: name,
      content: content,
      premadeGoalId: premadeGoalId,
      imagePath: imagePath,

      sortOrder: sortOrder,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
