import 'package:scope/features/projects/domain/models/project.dart';

class ProjectBuilder {
  String _id = 'test-project-id';
  String _name = 'Test Project';
  String _description = 'Test project description';
  bool _isDeleted = false;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  ProjectBuilder withId(String id) {
    _id = id;
    return this;
  }

  ProjectBuilder withName(String name) {
    _name = name;
    return this;
  }

  ProjectBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  ProjectBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  ProjectBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  ProjectBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  Project build() => Project(
    id: _id,
    name: _name,
    description: _description,
    isDeleted: _isDeleted,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
