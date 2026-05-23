import 'package:scope/features/journal/domain/models/journal_entry.dart';

class JournalEntryUpdateDto {
  JournalEntryUpdateDto({
    required this.entry,
    required this.headline,
    required this.content,
  });
  final JournalEntry entry;
  final String headline;
  final String content;
}
