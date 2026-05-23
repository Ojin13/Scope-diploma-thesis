import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/user_events/user_event_dto.dart';

class UserEventMapper {
  static Future<UserEvent> toDomain(
    UserEventsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<UserEventsTableData> toEntity(
    UserEvent domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }
}

extension UserEventsTableDataX on UserEventsTableData {
  UserEvent toDomain() {
    return UserEvent(
      id: id,
      eventType: eventType,
      eventData: eventData,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension UserEventX on UserEvent {
  UserEventsTableData toEntity({bool needsSync = false}) {
    return UserEventsTableData(
      id: id,
      eventType: eventType,
      eventData: eventData,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }

  UserEventDto toDto() {
    return UserEventDto(
      id: id,
      eventType: eventType,
      eventData: eventData,
      // Outbound DateTimes go as UTC - see skill `datetime-sync`.
      createdAt: createdAt.toUtc(),
    );
  }
}
