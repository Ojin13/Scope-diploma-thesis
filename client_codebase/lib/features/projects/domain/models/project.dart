import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'project.freezed.dart';

// the Personal project is virtual, it has no row and entries keep projectId null
@freezed
abstract class Project with _$Project implements BaseModel {
  factory Project({
    required String id,
    required String name,
    required String description,
    required bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _Project;
  Project._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory Project.empty(String id) {
    return Project(
      id: id,
      name: '',
      description: '',
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
