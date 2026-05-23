import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

import 'time_period_builder.dart';

class JournalEntryBuilder {
  String _id = 'test-journal-entry-id';
  String _headline = 'Test Headline';
  String _content = 'Test journal content';
  TimePeriod _timePeriod = TimePeriodBuilder().build();
  bool _isDeleted = false;
  String? _guidedJournalQuestionSetId;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  JournalEntryBuilder withId(String id) {
    _id = id;
    return this;
  }

  JournalEntryBuilder withHeadline(String headline) {
    _headline = headline;
    return this;
  }

  JournalEntryBuilder withContent(String content) {
    _content = content;
    return this;
  }

  JournalEntryBuilder withTimePeriod(TimePeriod timePeriod) {
    _timePeriod = timePeriod;
    return this;
  }

  JournalEntryBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  JournalEntryBuilder withGuidedJournalQuestionSetId(String? id) {
    _guidedJournalQuestionSetId = id;
    return this;
  }

  JournalEntryBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  JournalEntryBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  JournalEntry build() => JournalEntry(
    id: _id,
    headline: _headline,
    content: _content,
    timePeriod: _timePeriod,
    isDeleted: _isDeleted,
    guidedJournalQuestionSetId: _guidedJournalQuestionSetId,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
