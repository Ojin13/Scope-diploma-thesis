import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

import 'time_period_builder.dart';

class InfocardBuilder {
  String _id = 'test-infocard-id';
  String _name = 'Test Infocard';
  String _content = 'Test infocard content';
  bool _isRead = false;
  TimePeriod _timePeriod = TimePeriodBuilder().build();
  String _goalId = 'test-goal-id';
  bool _isDeleted = false;
  String? _imagePath;
  int _sortOrder = 0;

  InfocardBuilder withId(String id) {
    _id = id;
    return this;
  }

  InfocardBuilder withName(String name) {
    _name = name;
    return this;
  }

  InfocardBuilder withContent(String content) {
    _content = content;
    return this;
  }

  InfocardBuilder read() {
    _isRead = true;
    return this;
  }

  InfocardBuilder unread() {
    _isRead = false;
    return this;
  }

  InfocardBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  InfocardBuilder withImagePath(String? imagePath) {
    _imagePath = imagePath;
    return this;
  }

  InfocardBuilder withSortOrder(int sortOrder) {
    _sortOrder = sortOrder;
    return this;
  }

  InfocardBuilder withTimePeriod(TimePeriod timePeriod) {
    _timePeriod = timePeriod;
    return this;
  }

  InfocardBuilder withGoalId(String goalId) {
    _goalId = goalId;
    return this;
  }

  Infocard build() => Infocard(
    id: _id,
    name: _name,
    content: _content,
    isRead: _isRead,
    timePeriod: _timePeriod,
    goalId: _goalId,
    isDeleted: _isDeleted,
    imagePath: _imagePath,
    sortOrder: _sortOrder,
  );
}
